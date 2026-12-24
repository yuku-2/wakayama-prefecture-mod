-- Kii Wakayama MOD defines tuning (担当F実装 2026-12-12)
-- 決定済みテスト値（DECISIONS.md §6）は変更しない。訓練ゲート装備・補給とも0.0を維持する。

-- ===== 決定済み（DECISIONS.md §6、テスト値としての決定）=====
NDefines.NAI.WANTED_UNITS_MANPOWER_DIVISOR = 210
NDefines.NProduction.MIN_POSSIBLE_TRAINING_MANPOWER = 1000
NDefines.NDoctrines.BASE_MASTERY_GAIN_TARGET_MANPOWER = 1000.0
NDefines.NResistance.RESISTANCE_POP_LOW_CUTOFF = 3000
NDefines.NResistance.RESISTANCE_POP_VERY_LOW_CUTOFF = 10
NDefines.NResistance.GARRISON_MANPOWER_REINFORCEMENT_SPEED = 20.0
NDefines.NResistance.FOREIGN_MANPOWER_MIN_THRESHOLD = 50
NDefines.NResistance.RESISTANCE_TARGET_BASE = 25.0
NDefines.NResistance.COMPLIANCE_GROWTH_BASE = 0.225
NDefines.NAI.START_TRAINING_EQUIPMENT_LEVEL = 0.0
NDefines.NAI.START_TRAINING_SUPPLY_LEVEL = 0.0
NDefines.NAI.MIN_FACTORIES_TO_WANT_TO_IMPORT = { 0, 0, 0, 10, 0, 0, 0, 0, 0 } -- 資源順 steel/tungsten/oil/coal/food/timber/aluminium/rubber/chromium の coal 位置

-- ===== 航空規模（裁定: 標準航空団10機・収容20機/レベル・AI希望機数は約20機水準）=====
-- 収容はレベル×20機（白浜レベル5で100機、ヘリポートレベル1で20機）
NDefines.NBuildings.AIRBASE_CAPACITY_MULT = 20
-- 希望機数 = 基地容量×0.1 + 希望師団数×0.2（上限は希望師団数×0.5）
-- 例: 希望師団54・基地レベル5（容量100）で 10 + 10.8 = 約21機、上限27機
NDefines.NAI.WANTED_LAND_PLANES_PER_BASE_CAPACITY_FACTOR = 0.1
NDefines.NAI.WANTED_LAND_PLANES_PER_DIVISION = 0.0 -- 2026-12-24: 飛行場のない国が航空団配備を試みてinvalid commandを量産するため
NDefines.NAI.WANTED_LAND_PLANES_TOTAL_MAX_PER_DIVISION = 0.5
NDefines.NAI.AI_WANTED_LAND_BASED_PLANES_FACTOR = 1.0
NDefines.NAir.AIR_WING_MAX_SIZE = 20
NDefines.NAir.AIR_WING_AVERAGE_SIZE = 10
NDefines.NAir.ACE_WING_SIZE = 10

-- ===== 希望師団数・特殊部隊上限 =====
-- 希望師団数の上限（バニラ500）。和歌山市の頭打ちは最大勢力の枷と一体で要確認
NDefines.NAI.WANTED_UNITS_MAX_WANTED_CAP = 200
-- 山岳・上陸の比率（合計約22%）ではバニラ上限（非特殊部隊大隊の5%、下限24）に当たるため緩める
-- 例: 希望師団54では特殊部隊約70大隊（改良型6大隊換算）、非特殊部隊約254大隊×0.30=約76が上限
NDefines.NCountry.SPECIAL_FORCES_CAP_BASE = 0.30

-- ===== 上陸上限（海軍ドミナンス側と整合する小さな上限。バニラ4）=====
NDefines.NNavy.BASE_NAVAL_INVASION_DIVISION_CAP = 2

-- ===== 占領・抵抗（鎮圧必要量はバニラの1/5。裁定済み）=====
-- 抵抗25%で鎮圧3.75点、駐屯編成（歩兵4+憲兵、鎮圧7.2・45人）の約0.52個分＝約23人/州
NDefines.NResistance.SUPPRESSION_NEEDED_BY_RESISTANCE_POINT = 0.15
NDefines.NResistance.RESISTANCE_GROWTH_BASE = 0.1
NDefines.NResistance.RESISTANCE_DECAY_BASE = 0.15
NDefines.NResistance.RESISTANCE_ACTIVITY_CHANCE_AT_MAX_RESISTANCE = 0.15
NDefines.NResistance.GARRISON_EQUIPMENT_DELIVERY_SPEED = 0.1

-- ===== 補給（プロヴィンス密度が高いため、1プロヴィンスあたりの流量低下を半分にする）=====
NDefines.NSupply.CAPITAL_STARTING_PENALTY_PER_PROVINCE = 0.25
NDefines.NSupply.CAPITAL_ADDED_PENALTY_PER_PROVINCE = 0.6
NDefines.NSupply.NODE_STARTING_PENALTY_PER_PROVINCE = 0.25
NDefines.NSupply.NODE_ADDED_PENALTY_PER_PROVINCE = 0.35
NDefines.NSupply.NAVAL_BASE_STARTING_PENALTY_PER_PROVINCE = 0.42
NDefines.NSupply.NAVAL_BASE_ADDED_PENALTY_PER_PROVINCE = 0.55
NDefines.NSupply.SUPPLY_HUB_FULL_MOTORIZATION_TRUCK_COST = 6.0

-- ===== 外交AI（開始時全47国が保守主義で同イデオロギーのため、同盟の形成を抑える）=====
NDefines.NAI.DIPLOMACY_FACTION_NEUTRALITY_PENALTY = 80
NDefines.NAI.DIPLOMACY_CREATE_FACTION_FACTOR = 0.5

-- ===== 戦闘による陸軍経験値（2026-12-22ユーザー指示）=====
-- バニラ係数0.0008は師団1万人級の人的資源規模前提。1大隊10人の本MODでは
-- 交戦人的資源が約1/100となり戦闘でほぼ入らないため100倍にする（上限1.2/日は据え置き）
NDefines.NMilitary.FIELD_EXPERIENCE_SCALE = 0.08

-- ===== ドクトリン熟練度の下限（担当B申し送り。バニラ NDoctrines に実在、既定0.0）=====
-- 小規模部隊でも熟練度が最低限貯まるようにする
NDefines.NDoctrines.MIN_MASTERY_GAIN_PER_DAY = 0.02

