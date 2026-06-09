From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] satisfactorymodmanager: 3.0.7 -> 3.1.0
Date: Tue, 09 Jun 2026 00:20:53 +0000
Message-ID: <529712.patch.35970847a962@nixpkgs.nixlore.dev>
In-Reply-To: <529712@nixpkgs.nixlore.dev>
References: <529712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529712/commits/35970847a962bfa737795d4db6f59aa4c3fe4ae8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../add-generated-files.patch                 | 610 ++++++++++++------
 .../sa/satisfactorymodmanager/package.nix     |   6 +-
 2 files changed, 422 insertions(+), 194 deletions(-)

diff --git a/pkgs/by-name/sa/satisfactorymodmanager/add-generated-files.patch b/pkgs/by-name/sa/satisfactorymodmanager/add-generated-files.patch
index 549a643e3ecc..f3ea3538ec83 100644
--- a/pkgs/by-name/sa/satisfactorymodmanager/add-generated-files.patch
+++ b/pkgs/by-name/sa/satisfactorymodmanager/add-generated-files.patch
@@ -1,9 +1,9 @@
 diff --git a/frontend/src/lib/generated/graphql/graphql.schema.urql.json b/frontend/src/lib/generated/graphql/graphql.schema.urql.json
 new file mode 100644
-index 0000000..b8e497a
+index 0000000..afa2991
 --- /dev/null
 +++ b/frontend/src/lib/generated/graphql/graphql.schema.urql.json
-@@ -0,0 +1,3576 @@
+@@ -0,0 +1,3646 @@
 +{
 +  "__schema": {
 +    "queryType": {
@@ -18,6 +18,32 @@ index 0000000..b8e497a
 +    "types": [
 +      {
 +        "kind": "OBJECT",
++        "name": "AIUseDisclosureInfo",
++        "fields": [
++          {
++            "name": "disclosure_type",
++            "type": {
++              "kind": "NON_NULL",
++              "ofType": {
++                "kind": "SCALAR",
++                "name": "Any"
++              }
++            },
++            "args": []
++          },
++          {
++            "name": "message",
++            "type": {
++              "kind": "SCALAR",
++              "name": "Any"
++            },
++            "args": []
++          }
++        ],
++        "interfaces": []
++      },
++      {
++        "kind": "OBJECT",
 +        "name": "Announcement",
 +        "fields": [
 +          {
@@ -87,6 +113,18 @@ index 0000000..b8e497a
 +        "name": "CompatibilityInfo",
 +        "fields": [
 +          {
++            "name": "Controller",
++            "type": {
++              "kind": "NON_NULL",
++              "ofType": {
++                "kind": "OBJECT",
++                "name": "ControllerCompatibility",
++                "ofType": null
++              }
++            },
++            "args": []
++          },
++          {
 +            "name": "EA",
 +            "type": {
 +              "kind": "NON_NULL",
@@ -115,6 +153,32 @@ index 0000000..b8e497a
 +      },
 +      {
 +        "kind": "OBJECT",
++        "name": "ControllerCompatibility",
++        "fields": [
++          {
++            "name": "note",
++            "type": {
++              "kind": "SCALAR",
++              "name": "Any"
++            },
++            "args": []
++          },
++          {
++            "name": "state",
++            "type": {
++              "kind": "NON_NULL",
++              "ofType": {
++                "kind": "SCALAR",
++                "name": "Any"
++              }
++            },
++            "args": []
++          }
++        ],
++        "interfaces": []
++      },
++      {
++        "kind": "OBJECT",
 +        "name": "CreateVersionResponse",
 +        "fields": [
 +          {
@@ -549,6 +613,15 @@ index 0000000..b8e497a
 +        "name": "Mod",
 +        "fields": [
 +          {
++            "name": "ai_use_disclosure",
++            "type": {
++              "kind": "OBJECT",
++              "name": "AIUseDisclosureInfo",
++              "ofType": null
++            },
++            "args": []
++          },
++          {
 +            "name": "approved",
 +            "type": {
 +              "kind": "NON_NULL",
@@ -719,6 +792,14 @@ index 0000000..b8e497a
 +            "args": []
 +          },
 +          {
++            "name": "network_use_disclosure",
++            "type": {
++              "kind": "SCALAR",
++              "name": "Any"
++            },
++            "args": []
++          },
++          {
 +            "name": "popularity",
 +            "type": {
 +              "kind": "NON_NULL",
@@ -775,17 +856,6 @@ index 0000000..b8e497a
 +            "args": []
 +          },
 +          {
-+            "name": "toggle_network_use",
-+            "type": {
-+              "kind": "NON_NULL",
-+              "ofType": {
-+                "kind": "SCALAR",
-+                "name": "Any"
-+              }
-+            },
-+            "args": []
-+          },
-+          {
 +            "name": "updated_at",
 +            "type": {
 +              "kind": "NON_NULL",
@@ -3583,10 +3653,10 @@ index 0000000..b8e497a
 \ No newline at end of file
 diff --git a/frontend/src/lib/generated/graphql/graphql.ts b/frontend/src/lib/generated/graphql/graphql.ts
 new file mode 100644
-index 0000000..93bc403
+index 0000000..33a54d9
 --- /dev/null
 +++ b/frontend/src/lib/generated/graphql/graphql.ts
-@@ -0,0 +1,1007 @@
+@@ -0,0 +1,1046 @@
 +/* eslint-disable */
 +import type { TypedDocumentNode as DocumentNode } from '@graphql-typed-document-node/core';
 +export type Maybe<T> = T | null;
@@ -3619,6 +3689,23 @@ index 0000000..93bc403
 +  VirustotalID: { input: any; output: any; }
 +};
 +
++export type AiUseDisclosureInfo = {
++  __typename?: 'AIUseDisclosureInfo';
++  disclosure_type: AiUseDisclosureType;
++  message?: Maybe<Scalars['String']['output']>;
++};
++
++export type AiUseDisclosureInput = {
++  disclosure_type: AiUseDisclosureType;
++  message?: InputMaybe<Scalars['String']['input']>;
++};
++
++export enum AiUseDisclosureType {
++  AiUsage = 'ai_usage',
++  NoAiUsage = 'no_ai_usage',
++  RuntimeAiUsage = 'runtime_ai_usage'
++}
++
 +export type Announcement = {
 +  __typename?: 'Announcement';
 +  id: Scalars['AnnouncementID']['output'];
@@ -3641,11 +3728,13 @@ index 0000000..93bc403
 +
 +export type CompatibilityInfo = {
 +  __typename?: 'CompatibilityInfo';
++  Controller: ControllerCompatibility;
 +  EA: Compatibility;
 +  EXP: Compatibility;
 +};
 +
 +export type CompatibilityInfoInput = {
++  Controller: ControllerCompatibilityInput;
 +  EA: CompatibilityInput;
 +  EXP: CompatibilityInput;
 +};
@@ -3661,6 +3750,25 @@ index 0000000..93bc403
 +  Works = 'Works'
 +}
 +
++export type ControllerCompatibility = {
++  __typename?: 'ControllerCompatibility';
++  note?: Maybe<Scalars['String']['output']>;
++  state: ControllerCompatibilityState;
++};
++
++export type ControllerCompatibilityInput = {
++  note?: InputMaybe<Scalars['String']['input']>;
++  state: ControllerCompatibilityState;
++};
++
++export enum ControllerCompatibilityState {
++  Implicit = 'Implicit',
++  Partial = 'Partial',
++  Supported = 'Supported',
++  Unsupported = 'Unsupported',
++  Untested = 'Untested'
++}
++
 +export type CreateVersionResponse = {
 +  __typename?: 'CreateVersionResponse';
 +  auto_approved: Scalars['Boolean']['output'];
@@ -3749,6 +3857,7 @@ index 0000000..93bc403
 +
 +export type Mod = {
 +  __typename?: 'Mod';
++  ai_use_disclosure?: Maybe<AiUseDisclosureInfo>;
 +  approved: Scalars['Boolean']['output'];
 +  authors: Array<UserMod>;
 +  compatibility?: Maybe<CompatibilityInfo>;
@@ -3765,12 +3874,12 @@ index 0000000..93bc403
 +  logo_thumbhash?: Maybe<Scalars['String']['output']>;
 +  mod_reference: Scalars['ModReference']['output'];
 +  name: Scalars['String']['output'];
++  network_use_disclosure?: Maybe<Scalars['String']['output']>;
 +  popularity: Scalars['Int']['output'];
 +  short_description: Scalars['String']['output'];
 +  source_url?: Maybe<Scalars['String']['output']>;
 +  tags?: Maybe<Array<Tag>>;
 +  toggle_explicit_content: Scalars['Boolean']['output'];
-+  toggle_network_use: Scalars['Boolean']['output'];
 +  updated_at: Scalars['Date']['output'];
 +  version?: Maybe<Version>;
 +  versions: Array<Version>;
@@ -4062,7 +4171,6 @@ index 0000000..93bc403
 +  source_url?: InputMaybe<Scalars['String']['input']>;
 +  tagIDs?: InputMaybe<Array<Scalars['TagID']['input']>>;
 +  toggle_explicit_content?: InputMaybe<Scalars['Boolean']['input']>;
-+  toggle_network_use?: InputMaybe<Scalars['Boolean']['input']>;
 +};
 +
 +export type NewSatisfactoryVersion = {
@@ -4345,6 +4453,7 @@ index 0000000..93bc403
 +};
 +
 +export type UpdateMod = {
++  ai_use_disclosure?: InputMaybe<AiUseDisclosureInput>;
 +  authors?: InputMaybe<Array<UpdateUserMod>>;
 +  compatibility?: InputMaybe<CompatibilityInfoInput>;
 +  full_description?: InputMaybe<Scalars['String']['input']>;
@@ -4352,11 +4461,11 @@ index 0000000..93bc403
 +  logo?: InputMaybe<Scalars['Upload']['input']>;
 +  mod_reference?: InputMaybe<Scalars['ModReference']['input']>;
 +  name?: InputMaybe<Scalars['String']['input']>;
++  network_use_disclosure?: InputMaybe<Scalars['String']['input']>;
 +  short_description?: InputMaybe<Scalars['String']['input']>;
 +  source_url?: InputMaybe<Scalars['String']['input']>;
 +  tagIDs?: InputMaybe<Array<Scalars['TagID']['input']>>;
 +  toggle_explicit_content?: InputMaybe<Scalars['Boolean']['input']>;
-+  toggle_network_use?: InputMaybe<Scalars['Boolean']['input']>;
 +};
 +
 +export type UpdateSatisfactoryVersion = {
@@ -4597,10 +4706,10 @@ index 0000000..93bc403
 \ No newline at end of file
 diff --git a/frontend/src/lib/generated/i18n/de.json b/frontend/src/lib/generated/i18n/de.json
 new file mode 100644
-index 0000000..fa255a5
+index 0000000..5dcef55
 --- /dev/null
 +++ b/frontend/src/lib/generated/i18n/de.json
-@@ -0,0 +1,313 @@
+@@ -0,0 +1,320 @@
 +{
 +  "announcement" : {
 +    "go-offline" : "Offline gehen ",
@@ -4767,7 +4876,14 @@ index 0000000..fa255a5
 +      "popularity" : "Bekanntheit",
 +      "views" : "Aufrufe"
 +    },
-+    "search" : "Durchsuche Mods"
++    "search" : "Durchsuche Mods",
++    "tag" : {
++      "button-label" : null,
++      "match-all" : null,
++      "match-any" : null,
++      "match-mode" : null,
++      "none-available" : null
++    }
 +  },
 +  "mods-list" : {
 +    "no-mods-filtered" : "Keine Mods entsprechen deinen Filtern",
@@ -4917,10 +5033,10 @@ index 0000000..fa255a5
 \ No newline at end of file
 diff --git a/frontend/src/lib/generated/i18n/en.json b/frontend/src/lib/generated/i18n/en.json
 new file mode 100644
-index 0000000..30e33be
+index 0000000..2dbfb6b
 --- /dev/null
 +++ b/frontend/src/lib/generated/i18n/en.json
-@@ -0,0 +1,313 @@
+@@ -0,0 +1,320 @@
 +{
 +  "announcement" : {
 +    "go-offline" : "Go Offline",
@@ -5087,7 +5203,14 @@ index 0000000..30e33be
 +      "popularity" : "Popularity",
 +      "views" : "Views"
 +    },
-+    "search" : "Search mods"
++    "search" : "Search mods",
++    "tag" : {
++      "button-label" : "Filter by tags",
++      "match-all" : "Match all",
++      "match-any" : "Match any",
++      "match-mode" : "Match mode",
++      "none-available" : "No tags available"
++    }
 +  },
 +  "mods-list" : {
 +    "no-mods-filtered" : "No mods matching your search",
@@ -5237,10 +5360,10 @@ index 0000000..30e33be
 \ No newline at end of file
 diff --git a/frontend/src/lib/generated/i18n/es.json b/frontend/src/lib/generated/i18n/es.json
 new file mode 100644
-index 0000000..a2a9cc4
+index 0000000..5781704
 --- /dev/null
 +++ b/frontend/src/lib/generated/i18n/es.json
-@@ -0,0 +1,313 @@
+@@ -0,0 +1,320 @@
 +{
 +  "announcement" : {
 +    "go-offline" : "Desconectarse",
@@ -5407,7 +5530,14 @@ index 0000000..a2a9cc4
 +      "popularity" : "Popularidad",
 +      "views" : "Visitas"
 +    },
-+    "search" : "Buscar mods"
++    "search" : "Buscar mods",
++    "tag" : {
++      "button-label" : null,
++      "match-all" : null,
++      "match-any" : null,
++      "match-mode" : null,
++      "none-available" : null
++    }
 +  },
 +  "mods-list" : {
 +    "no-mods-filtered" : "No hay mods que coincidan con tus filtros",
@@ -5557,10 +5687,10 @@ index 0000000..a2a9cc4
 \ No newline at end of file
 diff --git a/frontend/src/lib/generated/i18n/fr.json b/frontend/src/lib/generated/i18n/fr.json
 new file mode 100644
-index 0000000..bb1c128
+index 0000000..c5a74f6
 --- /dev/null
 +++ b/frontend/src/lib/generated/i18n/fr.json
-@@ -0,0 +1,313 @@
+@@ -0,0 +1,320 @@
 +{
 +  "announcement" : {
 +    "go-offline" : "Passer hors-ligne",
@@ -5621,7 +5751,7 @@ index 0000000..bb1c128
 +    "are-you-sure-warning" : "Êtes-vous sûr de vouloir lancer ?",
 +    "cant-launch" : "SMM ne peut pas lancer cette installation",
 +    "cant-launch-tooltip" : "Le Gestionnaire de Mods n'est pas capable de lancer ce type d'installation, mais va toujours gérer les fichiers de mods pour vous. Lancer Satisfactory avec votre lanceur habituel.",
-+    "changes-queued" : "Les modifications n'ont pas encore été faites à vos fichiers. Cliquez sur le bouton ci-dessus pour appliquer les modification en attente. ",
++    "changes-queued" : "Changements non pris en compte. Cliquez sur le bouton ci-dessous pour appliquer les changements en attente.\n\n(Vous êtes en mode « Démarrage manuel » dans la file d'attente)",
 +    "game-running" : "Votre lanceur du jeu nous rapporte que le jeu est déjà lancé (ou encore en train de se fermer)",
 +    "incompatible-mods" : "{versionIncompatible, plural, one {{versionIncompatible} mod incompatible qui ne se chargera pas ou fera planter le jeu} other {{versionIncompatible} mods incompatibles qui ne se chargeront pas ou feront planter le jeu}}",
 +    "launch-in-progress" : "Lancement en cours...",
@@ -5685,7 +5815,7 @@ index 0000000..bb1c128
 +    "compatibility-note" : "Ce mod a été signalé en tant que {state} sur cette version du jeu.",
 +    "compatibility-note-none" : "(Aucun spécifié)",
 +    "compatibility-warning" : "Il y a eu des problèmes liés à ce mod, mais vous pouvez quand même essayer de l'installer. Détails :",
-+    "dependency" : "Ce mod est installé en tant que dépendance d'un autre mod. Il ne peut pas être installé ou supprimé seul.",
++    "dependency" : "Ce mod est déjà installé en tant que dépendance d'un autre mod. Il ne peut pas être désinstallé tant que d'autres mods en dépendent.",
 +    "disable" : "Ce mod est activé dans le profil actuel. Cliquez pour le désactiver, ce qui l'empêchera de se charger quand vous lancerez le jeu, mais il sera toujours présent dans ce profil.",
 +    "disable-queued" : "Ce mod est en attente de désactivation. Cliquez pour annuler.",
 +    "disabled-tooltip" : "Le mod est désactivé. Cliquez sur l'icone de pause pour l'activer.",
@@ -5727,13 +5857,20 @@ index 0000000..bb1c128
 +      "popularity" : "Popularité",
 +      "views" : "Vues"
 +    },
-+    "search" : "Rechercher un mod"
++    "search" : "Rechercher un mod",
++    "tag" : {
++      "button-label" : "Filtrer par étiquettes",
++      "match-all" : "Tout associer",
++      "match-any" : "Associer n’importe lequel",
++      "match-mode" : "Mode d’association",
++      "none-available" : "Aucune étiquette disponible"
++    }
 +  },
 +  "mods-list" : {
-+    "no-mods-filtered" : "Aucun mod trouvés avec ces filtres",
++    "no-mods-filtered" : "Aucun mods trouvés",
 +    "no-mods-found" : "Aucuns mods trouvé",
-+    "remove-search-filters" : null,
-+    "remove-search-text" : null,
++    "remove-search-filters" : "Supprimer les filtres de recherche",
++    "remove-search-text" : "Supprimer le texte de recherche",
 +    "show-all" : "Tout montrer"
 +  },
 +  "profiles" : {
@@ -5877,10 +6014,10 @@ index 0000000..bb1c128
 \ No newline at end of file
 diff --git a/frontend/src/lib/generated/i18n/hu.json b/frontend/src/lib/generated/i18n/hu.json
 new file mode 100644
-index 0000000..623e0af
+index 0000000..a48c161
 --- /dev/null
 +++ b/frontend/src/lib/generated/i18n/hu.json
-@@ -0,0 +1,313 @@
+@@ -0,0 +1,320 @@
 +{
 +  "announcement" : {
 +    "go-offline" : "Válts Offline módba",
@@ -6047,7 +6184,14 @@ index 0000000..623e0af
 +      "popularity" : "Népszerűség",
 +      "views" : "Megtekintések"
 +    },
-+    "search" : "Modok keresése"
++    "search" : "Modok keresése",
++    "tag" : {
++      "button-label" : null,
++      "match-all" : null,
++      "match-any" : null,
++      "match-mode" : null,
++      "none-available" : null
++    }
 +  },
 +  "mods-list" : {
 +    "no-mods-filtered" : "Nincsenek modok, amelyek megfelelnek a szűrőidnek.",
@@ -6241,10 +6385,10 @@ index 0000000..f00e903
 +};
 diff --git a/frontend/src/lib/generated/i18n/it.json b/frontend/src/lib/generated/i18n/it.json
 new file mode 100644
-index 0000000..638a182
+index 0000000..ec7ab22
 --- /dev/null
 +++ b/frontend/src/lib/generated/i18n/it.json
-@@ -0,0 +1,313 @@
+@@ -0,0 +1,320 @@
 +{
 +  "announcement" : {
 +    "go-offline" : "Vai Offline",
@@ -6411,7 +6555,14 @@ index 0000000..638a182
 +      "popularity" : "Popolarità",
 +      "views" : "Visualizzazioni"
 +    },
-+    "search" : "Cerca mod"
++    "search" : "Cerca mod",
++    "tag" : {
++      "button-label" : null,
++      "match-all" : null,
++      "match-any" : null,
++      "match-mode" : null,
++      "none-available" : null
++    }
 +  },
 +  "mods-list" : {
 +    "no-mods-filtered" : "Nessuna mod corrisponde ai tuoi filtri",
@@ -6561,10 +6712,10 @@ index 0000000..638a182
 \ No newline at end of file
 diff --git a/frontend/src/lib/generated/i18n/ja.json b/frontend/src/lib/generated/i18n/ja.json
 new file mode 100644
-index 0000000..c5d8734
+index 0000000..6459e23
 --- /dev/null
 +++ b/frontend/src/lib/generated/i18n/ja.json
-@@ -0,0 +1,313 @@
+@@ -0,0 +1,320 @@
 +{
 +  "announcement" : {
 +    "go-offline" : "オフラインモードにする",
@@ -6689,7 +6840,7 @@ index 0000000..c5d8734
 +    "compatibility-note" : "このModは今のゲームバージョンに対して{state}と報告されています。",
 +    "compatibility-note-none" : "(未指定)",
 +    "compatibility-warning" : "このModは幾つかの問題を抱えているようですが、インストールすることはできます。詳細情報:",
-+    "dependency" : "このModは他のModで必須とされています。単体でのインストールと削除はできません。",
++    "dependency" : "このModは他のModで必須とされています。他Modがこれを必要としている限り、これは削除できません。",
 +    "disable" : "このModはこのプロファイル内で有効化されています。ここを押して無効化します。無効化されたModはゲームに読み込まれませんがプロファイル内には残ります。",
 +    "disable-queued" : "このModは無効化の適用待ちをしています。ここを押して無効化をキャンセルします。",
 +    "disabled-tooltip" : "このModは無効化状態です。このポーズアイコンを押して有効化します。",
@@ -6731,13 +6882,20 @@ index 0000000..c5d8734
 +      "popularity" : "人気",
 +      "views" : "閲覧数"
 +    },
-+    "search" : "Modを探す…"
++    "search" : "Modを探す…",
++    "tag" : {
++      "button-label" : "タグでフィルターをかける",
++      "match-all" : "全て一致",
++      "match-any" : "部分一致",
++      "match-mode" : "一致方法",
++      "none-available" : "タグが利用不可"
++    }
 +  },
 +  "mods-list" : {
 +    "no-mods-filtered" : "検索に該当するModがありませんでした",
 +    "no-mods-found" : "該当Mod無し",
-+    "remove-search-filters" : null,
-+    "remove-search-text" : null,
++    "remove-search-filters" : "検索フィルターを外す",
++    "remove-search-text" : "検索ワードの消去",
 +    "show-all" : "全て表示する"
 +  },
 +  "profiles" : {
@@ -6881,10 +7039,10 @@ index 0000000..c5d8734
 \ No newline at end of file
 diff --git a/frontend/src/lib/generated/i18n/ko.json b/frontend/src/lib/generated/i18n/ko.json
 new file mode 100644
-index 0000000..4aacc27
+index 0000000..ae617f6
 --- /dev/null
 +++ b/frontend/src/lib/generated/i18n/ko.json
-@@ -0,0 +1,313 @@
+@@ -0,0 +1,320 @@
 +{
 +  "announcement" : {
 +    "go-offline" : "오프라인으로 변경",
@@ -7051,7 +7209,14 @@ index 0000000..4aacc27
 +      "popularity" : "인기도",
 +      "views" : "조회수"
 +    },
-+    "search" : "모드 검색"
++    "search" : "모드 검색",
++    "tag" : {
++      "button-label" : "태그로 필터링",
++      "match-all" : "모두 일치",
++      "match-any" : "부분 일치",
++      "match-mode" : "일치 모드",
++      "none-available" : "사용 가능한 태그 없음"
++    }
 +  },
 +  "mods-list" : {
 +    "no-mods-filtered" : "필터 결과에 맞는 모드 없음",
@@ -7201,10 +7366,10 @@ index 0000000..4aacc27
 \ No newline at end of file
 diff --git a/frontend/src/lib/generated/i18n/lt.json b/frontend/src/lib/generated/i18n/lt.json
 new file mode 100644
-index 0000000..9273d83
+index 0000000..85c1b09
 --- /dev/null
 +++ b/frontend/src/lib/generated/i18n/lt.json
-@@ -0,0 +1,313 @@
+@@ -0,0 +1,320 @@
 +{
 +  "announcement" : {
 +    "go-offline" : "Atsijunkite",
@@ -7371,7 +7536,14 @@ index 0000000..9273d83
 +      "popularity" : "Populiarumas",
 +      "views" : "Peržiūros"
 +    },
-+    "search" : "Ieškoti modų"
++    "search" : "Ieškoti modų",
++    "tag" : {
++      "button-label" : null,
++      "match-all" : null,
++      "match-any" : null,
++      "match-mode" : null,
++      "none-available" : null
++    }
 +  },
 +  "mods-list" : {
 +    "no-mods-filtered" : null,
@@ -7521,10 +7693,10 @@ index 0000000..9273d83
 \ No newline at end of file
 diff --git a/frontend/src/lib/generated/i18n/mt.json b/frontend/src/lib/generated/i18n/mt.json
 new file mode 100644
-index 0000000..03d5ab7
+index 0000000..c53b9a3
 --- /dev/null
 +++ b/frontend/src/lib/generated/i18n/mt.json
-@@ -0,0 +1,313 @@
+@@ -0,0 +1,320 @@
 +{
 +  "announcement" : {
 +    "go-offline" : null,
@@ -7691,7 +7863,14 @@ index 0000000..03d5ab7
 +      "popularity" : null,
 +      "views" : null
 +    },
-+    "search" : null
++    "search" : null,
++    "tag" : {
++      "button-label" : null,
++      "match-all" : null,
++      "match-any" : null,
++      "match-mode" : null,
++      "none-available" : null
++    }
 +  },
 +  "mods-list" : {
 +    "no-mods-filtered" : null,
@@ -7841,10 +8020,10 @@ index 0000000..03d5ab7
 \ No newline at end of file
 diff --git a/frontend/src/lib/generated/i18n/nl.json b/frontend/src/lib/generated/i18n/nl.json
 new file mode 100644
-index 0000000..cd16dff
+index 0000000..4ddbf8c
 --- /dev/null
 +++ b/frontend/src/lib/generated/i18n/nl.json
-@@ -0,0 +1,313 @@
+@@ -0,0 +1,320 @@
 +{
 +  "announcement" : {
 +    "go-offline" : "Ga Offline",
@@ -8011,7 +8190,14 @@ index 0000000..cd16dff
 +      "popularity" : "Populariteit",
 +      "views" : "Weergaven"
 +    },
-+    "search" : "Zoek mods"
++    "search" : "Zoek mods",
++    "tag" : {
++      "button-label" : null,
++      "match-all" : null,
++      "match-any" : null,
++      "match-mode" : null,
++      "none-available" : null
++    }
 +  },
 +  "mods-list" : {
 +    "no-mods-filtered" : "Er zijn geen mods die aan je filters voldoen.",
@@ -8161,10 +8347,10 @@ index 0000000..cd16dff
 \ No newline at end of file
 diff --git a/frontend/src/lib/generated/i18n/pl.json b/frontend/src/lib/generated/i18n/pl.json
 new file mode 100644
-index 0000000..0b7dc61
+index 0000000..7e5b616
 --- /dev/null
 +++ b/frontend/src/lib/generated/i18n/pl.json
-@@ -0,0 +1,313 @@
+@@ -0,0 +1,320 @@
 +{
 +  "announcement" : {
 +    "go-offline" : "Przejdź w Tryb Offline",
@@ -8233,7 +8419,7 @@ index 0000000..0b7dc61
 +    "play" : "Zagraj w Satisfactory",
 +    "possibly-incompatible-mods" : "{versionPossiblyCompatible, plural, one {Jeden mod {versionPossiblyCompatible, plural, one {jest} few {są} many {jest} other {są}} prawdopodobnie niekompatybilny z twoją grą} many {# modów {versionPossiblyCompatible, plural, one {jest} few {są} many {jest} other {są}} prawdopodobnie niekompatybilnych z twoją grą} other {# mody {versionPossiblyCompatible, plural, one {jest} few {są} many {jest} other {są}} prawdopodobnie niekompatybilne z twoją grą} }",
 +    "profile-change-queued" : "Zmiany nie zostały jeszcze zastosowane dla twoich modów. Naciśnij przycisk poniżej, aby zastosować nowy profil.\n\n(Jesteś w trybie Kolejki \"Zastosuj manualnie\")",
-+    "ready" : "Jesteś gotów do akcji:\n\nInformacja: Menadżer modów już skończył instalować dla Ciebie mody. Możesz wystartować grę używając swojego standardowego programu do uruchamiania gier, a mody i tak się załadują.",
++    "ready" : "Jesteś gotów do akcji!\n\nInformacja: Menadżer modów już skończył instalować dla Ciebie mody. Możesz wystartować grę używając swojego standardowego programu do uruchamiania gier, a mody i tak się załadują.",
 +    "reported-incompatible-mods" : "{reportedIncompatible, plural, one {Jeden mod} few {# mody} many {# modów} other {# mody}} {reportedIncompatible, plural, one {został zgłoszony jako Niedziałający} few {zostały zgłoszone jako Niedziałające} many {zostało zgłoszonych jako Niedziałających} other {zostały zgłoszone jako Niedziałające}} na tej wersji gry. Przeczytaj opis lub informacje o kompatybilności {versionIncompatible, plural, one {moda} few {modów} many {modów} other {modów}} po więcej informacji",
 +    "reported-possibly-compatible-mods" : "{reportedPossiblyCompatible, plural, one {Jeden mod} few {# mody} many {# modów} other {# mody}} {reportedPossiblyCompatible, plural, one {został zgłoszony jako Uszkodzony} few {zostały zgłoszone jako Uszkodzone} many {zostało zgłoszonych jako Uszkodzone} other {zostały zgłoszone jako Uszkodzone}} na tej wersji gry. Przeczytaj opis lub informacje o kompatybilności {versionIncompatible, plural, one {moda} few {modów} many {modów} other {modów}} po więcej informacji",
 +    "you-have-warning-mods" : "Masz:"
@@ -8331,7 +8517,14 @@ index 0000000..0b7dc61
 +      "popularity" : "Popularność",
 +      "views" : "Wyświetlenia"
 +    },
-+    "search" : "Szukaj mody"
++    "search" : "Szukaj mody",
++    "tag" : {
++      "button-label" : "Filtruj według tagów",
++      "match-all" : "Dopasuj wszystkie",
++      "match-any" : "Dopasuj którekolwiek",
++      "match-mode" : "Tryb dopasowywania",
++      "none-available" : "Brak dostępnych tagów"
++    }
 +  },
 +  "mods-list" : {
 +    "no-mods-filtered" : "Żadne mody nie pasują do kryteriów wyszukiwania.",
@@ -8407,7 +8600,7 @@ index 0000000..0b7dc61
 +    "copy-mod-list" : "Skopiuj listę modów",
 +    "debug" : "Debugowanie",
 +    "generate-debug-info" : "Wygeneruj informacje debugowania",
-+    "go-online-offline" : "Pójdź {offline, select, true {online} other {offline}}",
++    "go-online-offline" : "Przejdź w Tryb {offline, select, true {online} other {offline}}",
 +    "language" : "Język",
 +    "launch-button" : "Przycisk uruchamiania",
 +    "launch-button.button" : "Przycisk",
@@ -8481,10 +8674,10 @@ index 0000000..0b7dc61
 \ No newline at end of file
 diff --git a/frontend/src/lib/generated/i18n/pt-BR.json b/frontend/src/lib/generated/i18n/pt-BR.json
 new file mode 100644
-index 0000000..65dc070
+index 0000000..aa31a49
 --- /dev/null
 +++ b/frontend/src/lib/generated/i18n/pt-BR.json
-@@ -0,0 +1,313 @@
+@@ -0,0 +1,320 @@
 +{
 +  "announcement" : {
 +    "go-offline" : "Ficar Offline",
@@ -8651,7 +8844,14 @@ index 0000000..65dc070
 +      "popularity" : "Nome",
 +      "views" : "Visualizações"
 +    },
-+    "search" : "Pesquisar mods"
++    "search" : "Pesquisar mods",
++    "tag" : {
++      "button-label" : null,
++      "match-all" : null,
++      "match-any" : null,
++      "match-mode" : null,
++      "none-available" : null
++    }
 +  },
 +  "mods-list" : {
 +    "no-mods-filtered" : "Nenhum mod que corresponda aos seus filtros",
@@ -8801,10 +9001,10 @@ index 0000000..65dc070
 \ No newline at end of file
 diff --git a/frontend/src/lib/generated/i18n/ru.json b/frontend/src/lib/generated/i18n/ru.json
 new file mode 100644
-index 0000000..650fd1c
+index 0000000..ea8b60c
 --- /dev/null
 +++ b/frontend/src/lib/generated/i18n/ru.json
-@@ -0,0 +1,313 @@
+@@ -0,0 +1,320 @@
 +{
 +  "announcement" : {
 +    "go-offline" : "Перейти в офлайн",
@@ -8971,7 +9171,14 @@ index 0000000..650fd1c
 +      "popularity" : "Популярность",
 +      "views" : "Просмотры"
 +    },
-+    "search" : "Поиск модов"
++    "search" : "Поиск модов",
++    "tag" : {
++      "button-label" : null,
++      "match-all" : null,
++      "match-any" : null,
++      "match-mode" : null,
++      "none-available" : null
++    }
 +  },
 +  "mods-list" : {
 +    "no-mods-filtered" : " Нет модов, соответствующих вашим фильтрам",
@@ -9121,148 +9328,148 @@ index 0000000..650fd1c
 \ No newline at end of file
 diff --git a/frontend/src/lib/generated/i18n/tr.json b/frontend/src/lib/generated/i18n/tr.json
 new file mode 100644
-index 0000000..03d5ab7
+index 0000000..e4b9db2
 --- /dev/null
 +++ b/frontend/src/lib/generated/i18n/tr.json
-@@ -0,0 +1,313 @@
+@@ -0,0 +1,320 @@
 +{
 +  "announcement" : {
-+    "go-offline" : null,
-+    "go-online" : null,
-+    "healthcheck" : null,
-+    "offline" : null
++    "go-offline" : "Çevrimdışı Moda Geç",
++    "go-online" : "Çevrimiçi Moda Geç",
++    "healthcheck" : "ficsit.app adresine ulaşılamadı. İnternet bağlantınızı kontrol edin veya çevrimdışı modu kullanmayı deneyin. (Mod Yöneticisi Ayarları > Çevrimdışı Moda Geç)",
++    "offline" : "Şu anda çevrimdışısınız. Bazı özellikler kullanılamayabilir. (Yeniden bağlanmak için Mod Yöneticisi Ayarları > Çevrimiçi Moda Geç seçeneğini kullanın.)"
 +  },
 +  "common" : {
-+    "add" : null,
-+    "cancel" : null,
-+    "close" : null,
-+    "delete" : null,
-+    "import" : null,
-+    "loading" : null,
-+    "rename" : null
++    "add" : "Ekle",
++    "cancel" : "İptal",
++    "close" : "Kapat",
++    "delete" : "Sil",
++    "import" : "İçe Aktar",
++    "loading" : "Yükleniyor...",
++    "rename" : "Yeniden Adlandır"
 +  },
 +  "error" : {
-+    "failed_to_generate_debug" : null,
-+    "generate_debug_info" : null,
-+    "help" : null,
-+    "invalid_installs" : null,
-+    "no_installs" : null,
-+    "open_log_docs" : null,
-+    "open_modding_discord" : null,
-+    "open_modding_discord.must_generate_debug_first" : null,
-+    "reporting_directions" : null,
-+    "title" : null
++    "failed_to_generate_debug" : "Hata ayıklama dosyası oluşturulurken bir hata oluştu. Daha fazla bilgi için Satisfactory Mod Manager günlük dosyalarını manuel olarak kontrol edin ve bu durumu Discord üzerinden bildirin. Nasıl yapılacağını öğrenmek ve dökümantasyonu açmak için aşağıdaki düğmeyi kullanın.",
++    "generate_debug_info" : "Hata Ayıklama Bilgisi Oluştur",
++    "help" : "Bir sorun mu var? Aşağıdaki düğmeye tıklayın ve oluşturulan ZIP dosyasını modlama Discord'undaki #help-using-mods kanalına gönderin.",
++    "invalid_installs" : "{invalidInstalls, plural, other {{invalidInstalls} geçersiz Satisfactory kurulumu bulundu} }",
++    "no_installs" : "Satisfactory kurulumu bulunamadı",
++    "open_log_docs" : "Günlük Kaydı Belgelerini Aç",
++    "open_modding_discord" : "Modlama Discord'unu Aç",
++    "open_modding_discord.must_generate_debug_first" : "Önce hata ayıklama bilgisi oluşturmalısınız",
++    "reporting_directions" : "Bir sorun mu var? Günlük kayıtlarını toplamak için aşağıdaki düğmeye tıklayın, ardından oluşturulan ZIP dosyasını modlama Discord'undaki #help-using-mods kanalına gönderin.",
++    "title" : "Bir şeyler ters gitti"
 +  },
 +  "external-install-mod" : {
-+    "already-installed" : null,
-+    "error-loading" : null,
-+    "in-queue" : null,
-+    "install" : null,
-+    "latest-version" : null,
-+    "title" : null,
-+    "version" : null
++    "already-installed" : "Zaten yüklü",
++    "error-loading" : "Mod ayrıntıları yüklenirken hata oluştu",
++    "in-queue" : "Sırada",
++    "install" : "Yükle",
++    "latest-version" : "En son sürüm",
++    "title" : "Mod yükle",
++    "version" : "Sürüm {version}"
 +  },
 +  "first_time_setup" : {
-+    "acknowledge" : null,
-+    "change_later_hint" : null,
-+    "intro" : null,
-+    "open_welcome_guide" : null,
++    "acknowledge" : "Başlayalım!",
++    "change_later_hint" : "Bu ayarları daha sonra istediğiniz zaman \"Mod Yöneticisi Ayarları\" menüsünden değiştirebilirsiniz.",
++    "intro" : "Başlamak için tercihlerinizi seçin.",
++    "open_welcome_guide" : "Karşılama Rehberini Aç",
 +    "option" : {
 +      "language" : {
-+        "title" : null
++        "title" : "Mümkün olan yerlerde bu dili kullan:"
 +      },
 +      "queue-auto-start" : {
-+        "disabled" : null,
-+        "enabled" : null,
-+        "title" : null
++        "disabled" : "\"Uygula\" düğmesine basmamı bekle",
++        "enabled" : "Değişiklikleri hemen uygula",
++        "title" : "Bir mode eklediğimde veya kaldırdığımda ya da profil değiştirdiğimde..."
 +      }
 +    },
-+    "title" : null
++    "title" : "Satisfactory Mod Manager'a Hoş Geldiniz!"
 +  },
 +  "launch-button" : {
-+    "apply-profile-change" : null,
-+    "apply-queued" : null,
-+    "are-you-sure-warning" : null,
-+    "cant-launch" : null,
-+    "cant-launch-tooltip" : null,
-+    "changes-queued" : null,
-+    "game-running" : null,
-+    "incompatible-mods" : null,
-+    "launch-in-progress" : null,
-+    "operation-in-progress" : null,
-+    "play" : null,
-+    "possibly-incompatible-mods" : null,
-+    "profile-change-queued" : null,
-+    "ready" : null,
-+    "reported-incompatible-mods" : null,
-+    "reported-possibly-compatible-mods" : null,
-+    "you-have-warning-mods" : null
++    "apply-profile-change" : "{profile} Profilini Uygula",
++    "apply-queued" : "{queued, plural, one {# değişikliği uygula} other {# değişikliği uygula}}",
++    "are-you-sure-warning" : "Başlatmak istediğinizden emin misiniz?",
++    "cant-launch" : "SMM bu kurulumu başlatamıyor",
++    "cant-launch-tooltip" : "Mod Yöneticisi bu kurulum türünü başlatamaz ancak mod dosyalarını yine de sizin için yönetir. Satisfactory'i kullandığınız oyun başlatıcısı üzerinden başlatın.",
++    "changes-queued" : "Değişiklikler henüz mod dosyalarınıza uygulanmadı. Sıraya aldığınız değişiklikleri uygulamak için aşağıdaki düğmeye tıklayın.\n\n(Kuyruk “Elle başlat” modundasınız.)",
++    "game-running" : "Oyun başlatıcınız, oyunun zaten çalıştığını veya hâlâ kapanma aşamasında olduğunu bildiriyor.",
++    "incompatible-mods" : "{versionIncompatible, plural, one {Oyununuzla uyumsuz olan ve yüklenmeyebilecek ya da oyunun çökmesine neden olabilecek {versionIncompatible} mod var} other {Oyununuzla uyumsuz olan ve yüklenmeyebilecek ya da oyunun çökmesine neden olabilecek {versionIncompatible} modlar var}}",
++    "launch-in-progress" : "Başlatılıyor...",
++    "operation-in-progress" : "Zaten devam eden bir işlem var.",
++    "play" : "Satisfactory Oyna",
++    "possibly-incompatible-mods" : "{versionPossiblyCompatible, plural, one {Oyununuzla büyük olasılıkla uyumsuz olan bir mod var} other {Oyununuzla büyük olasılıkla uyumsuz olan {versionPossiblyCompatible} mod var}}",
++    "profile-change-queued" : "Değişiklikler henüz mod dosyalarınıza uygulanmadı. Yeni profili uygulamak için aşağıdaki düğmeye tıklayın.\n\n(Kuyruk “Elle başlat” modundasınız.)",
++    "ready" : "Başlamaya hazırsınız!\n\nNot: Mod Yöneticisi mod dosyalarını yüklemeyi zaten tamamladı. Oyunu kullandığınız oyun başlatıcısından da başlatabilirsiniz; modlar yine yüklenecektir.",
++    "reported-incompatible-mods" : "Bu oyun sürümünde {reportedIncompatible, plural, one {# mod} other {# mod}} bozuk olarak bildirilmiş. Daha fazla bilgi için {versionIncompatible, plural, one {modun} other {modların}} açıklamasını veya uyumluluk notlarını okuyun.",
++    "reported-possibly-compatible-mods" : "Bu oyun sürümünde {reportedPossiblyCompatible, plural, one {# mod} other {# mod}} hasarlı olarak bildirilmiş. Daha fazla bilgi için {versionIncompatible, plural, one {modun} other {modların}} açıklamasını veya uyumluluk notlarını okuyun.",
++    "you-have-warning-mods" : "Şunlara sahipsiniz:"
 +  },
 +  "left-bar" : {
-+    "export" : null,
-+    "ficsit-app" : null,
-+    "game-version" : null,
-+    "help" : null,
-+    "install-invalid" : null,
-+    "install-invalid-tooltip" : null,
-+    "install-loading" : null,
-+    "install-loading-tooltip" : null,
-+    "install-unknown" : null,
-+    "install-unknown-tooltip" : null,
-+    "links" : null,
-+    "manage-servers" : null,
-+    "mods-off" : null,
-+    "mods-on" : null,
-+    "other" : null,
-+    "profile" : null,
-+    "queue-blocking-switching-tooltip" : null,
-+    "satisfactory-modding-discord" : null,
-+    "smm-github" : null,
-+    "updates" : null
++    "export" : "Dışa Aktar",
++    "ficsit-app" : "ficsit.app (Mod Deposu)",
++    "game-version" : "Oyun Kurulumunu Seç",
++    "help" : "Yardım",
++    "install-invalid" : "Geçersiz",
++    "install-invalid-tooltip" : "Durum: SMM bu kurulumu yönetemiyor",
++    "install-loading" : "Yükleniyor...",
++    "install-loading-tooltip" : "Durum: Yükleniyor...",
++    "install-unknown" : "Bilinmiyor",
++    "install-unknown-tooltip" : "Durum: Bu kurulum hakkında bilgi alınamadı",
++    "links" : "Bağlantılar",
++    "manage-servers" : "Sunucuları Yönet",
++    "mods-off" : "Modlar kapalı",
++    "mods-on" : "Modlar açık",
++    "other" : "Diğer",
++    "profile" : "Profil",
++    "queue-blocking-switching-tooltip" : "{number, plural, one {Sırada {number} işlem var. Kurulum veya profil değiştirmeden önce işlemi uygulayın ya da iptal edin.} other {Sırada {number} işlem var. Kurulum veya profil değiştirmeden önce işlemleri uygulayın ya da iptal edin.}}",
++    "satisfactory-modding-discord" : "Satisfactory Modding Discord",
++    "smm-github" : "SMM GitHub",
++    "updates" : "Güncellemeler"
 +  },
 +  "mod-changelog" : {
-+    "title" : null
++    "title" : "<1>{mod}</1> Değişiklik Günlüğü"
 +  },
 +  "mod-details" : {
-+    "change-version" : null,
-+    "change-version-any" : null,
-+    "change-version-or-newer" : null,
-+    "changelogs" : null,
-+    "compatibility" : null,
-+    "compatibility-branch" : null,
-+    "compatibility-unknown" : null,
-+    "compatibility-unknown-tooltip" : null,
-+    "contributors" : null,
-+    "created" : null,
-+    "downloads" : null,
-+    "installed-version" : null,
-+    "latest-version" : null,
-+    "mod-author" : null,
-+    "offline-mode" : null,
-+    "size" : null,
-+    "updated" : null,
-+    "view-on-ficsit-app" : null,
-+    "views" : null
++    "change-version" : "Sürümü Değiştir",
++    "change-version-any" : "Herhangi Biri",
++    "change-version-or-newer" : "veya daha yenisi",
++    "changelogs" : "Değişiklik Günlükleri",
++    "compatibility" : "Uyumluluk",
++    "compatibility-branch" : "Bu mod, {branch} dalında {state} olarak bildirilmiş.",
++    "compatibility-unknown" : "Bilinmiyor",
++    "compatibility-unknown-tooltip" : "Bu mod için henüz uyumluluk bilgisi bildirilmemiş. Modu deneyip bilginin güncellenemebilmesi için Discord üzerinden bizimle iletişime geçebilirsiniz!",
++    "contributors" : "Katkıda Bulunanlar <1>({authors})</1>",
++    "created" : "Oluşturulma Tarihi",
++    "downloads" : "Toplam İndirme",
++    "installed-version" : "Yüklü Sürüm",
++    "latest-version" : "En Son Sürüm",
++    "mod-author" : "Mod geliştiricisi:",
++    "offline-mode" : "Çevrimdışı mod etkin. Değişiklik günlükleri ve açıklamalar kullanılamıyor.",
++    "size" : "Boyut",
++    "updated" : "Güncellenme Tarihi",
++    "view-on-ficsit-app" : "ficsit.app'te Görüntüle",
++    "views" : "Görüntülenme"
 +  },
 +  "mod-list-item" : {
-+    "by-author" : null,
-+    "compatibility-note" : null,
-+    "compatibility-note-none" : null,
-+    "compatibility-warning" : null,
-+    "dependency" : null,
-+    "disable" : null,
-+    "disable-queued" : null,
-+    "disabled-tooltip" : null,
-+    "enable" : null,
-+    "enable-queued" : null,
-+    "favorite" : null,
-+    "hidden" : null,
-+    "install" : null,
-+    "no-tags" : null,
-+    "not-installable" : null,
-+    "queued" : null,
-+    "queued-install" : null,
-+    "queued-uninstall" : null,
++    "by-author" : "Tarafından",
++    "compatibility-note" : "Bu mod, bu oyun sürümünde {state} olarak bildirilmiş.",
++    "compatibility-note-none" : "(Belirtilmemiş)",
++    "compatibility-warning" : "Bu modla ilgili sorunlar bildirilmiş, ancak yine de yüklemeyi deneyebilirsiniz. Ayrıntılar:",
++    "dependency" : "Bu mod, başka bir modun bağımlılığı olarak zaten yüklü. Diğer modlar buna bağlı olduğu sürece kaldırılamaz.",
++    "disable" : "Bu mod bu profilde etkin. Devre dışı bırakmak için tıklayın. Bu işlem, oyunu başlattığınızda modun yüklenmesini engeller ancak modu profilin bir parçası olarak tutar.",
++    "disable-queued" : "Bu mod devre dışı bırakılmak üzere sıraya alındı. İşlemi iptal etmek için tıklayın.",
++    "disabled-tooltip" : "Bu mod devre dışı. Etkinleştirmek için duraklatma simgesine tıklayın.",
++    "enable" : "Bu modu etkinleştirmek için tıklayın.",
++    "enable-queued" : "Bu mod etkinleştirilmek üzere sıraya alındı. İşlemi iptal etmek için tıklayın.",
++    "favorite" : "Bu modu favorilerinize eklemek için tıklayın. Bir modun favorilere eklenmesi, yüklü olup olmamasından bağımsızdır; seçili profiliniz ne olursa olsun modu daha sonra kolayca bulmanızı sağlar.",
++    "hidden" : "Bu mod geliştiricisi tarafından gizlendi.",
++    "install" : "Bu modu yüklemek için tıklayın.",
++    "no-tags" : "(etiket yok)",
++    "not-installable" : "Bu modu yükleyemezsiniz. Nedeni:",
++    "queued" : "Bu mod başka bir işlem için zaten sıraya alınmış.",
++    "queued-install" : "Bu mod yüklenmek üzere sıraya alındı. İşlemi iptal etmek için tıklayın.",
++    "queued-uninstall" : "Bu mod kaldırılmak üzere sıraya alındı. İşlemi iptal etmek için tıklayın.",
 +    "unavailable" : null,
 +    "unfavorite" : null,
 +    "uninstall" : null,
@@ -9291,7 +9498,14 @@ index 0000000..03d5ab7
 +      "popularity" : null,
 +      "views" : null
 +    },
-+    "search" : null
++    "search" : null,
++    "tag" : {
++      "button-label" : null,
++      "match-all" : null,
++      "match-any" : null,
++      "match-mode" : null,
++      "none-available" : null
++    }
 +  },
 +  "mods-list" : {
 +    "no-mods-filtered" : null,
@@ -9441,10 +9655,10 @@ index 0000000..03d5ab7
 \ No newline at end of file
 diff --git a/frontend/src/lib/generated/i18n/zh-Hans.json b/frontend/src/lib/generated/i18n/zh-Hans.json
 new file mode 100644
-index 0000000..d9b69a1
+index 0000000..09d2cd8
 --- /dev/null
 +++ b/frontend/src/lib/generated/i18n/zh-Hans.json
-@@ -0,0 +1,313 @@
+@@ -0,0 +1,320 @@
 +{
 +  "announcement" : {
 +    "go-offline" : "进入离线模式",
@@ -9611,7 +9825,14 @@ index 0000000..d9b69a1
 +      "popularity" : "近期人气",
 +      "views" : "浏览量"
 +    },
-+    "search" : "搜索模组"
++    "search" : "搜索模组",
++    "tag" : {
++      "button-label" : null,
++      "match-all" : null,
++      "match-any" : null,
++      "match-mode" : null,
++      "none-available" : null
++    }
 +  },
 +  "mods-list" : {
 +    "no-mods-filtered" : "没有符合条件的模组",
@@ -9761,10 +9982,10 @@ index 0000000..d9b69a1
 \ No newline at end of file
 diff --git a/frontend/src/lib/generated/i18n/zh-Hant.json b/frontend/src/lib/generated/i18n/zh-Hant.json
 new file mode 100644
-index 0000000..4ef7c49
+index 0000000..e293433
 --- /dev/null
 +++ b/frontend/src/lib/generated/i18n/zh-Hant.json
-@@ -0,0 +1,313 @@
+@@ -0,0 +1,320 @@
 +{
 +  "announcement" : {
 +    "go-offline" : "進入離線模式",
@@ -9931,7 +10152,14 @@ index 0000000..4ef7c49
 +      "popularity" : null,
 +      "views" : null
 +    },
-+    "search" : null
++    "search" : null,
++    "tag" : {
++      "button-label" : null,
++      "match-all" : null,
++      "match-any" : null,
++      "match-mode" : null,
++      "none-available" : null
++    }
 +  },
 +  "mods-list" : {
 +    "no-mods-filtered" : null,
diff --git a/pkgs/by-name/sa/satisfactorymodmanager/package.nix b/pkgs/by-name/sa/satisfactorymodmanager/package.nix
index 3172ab24f6c2..7b5cceae24d5 100644
--- a/pkgs/by-name/sa/satisfactorymodmanager/package.nix
+++ b/pkgs/by-name/sa/satisfactorymodmanager/package.nix
@@ -17,13 +17,13 @@ let
 in
 buildGoModule rec {
   pname = "satisfactorymodmanager";
-  version = "3.0.7";
+  version = "3.1.0";
 
   src = fetchFromGitHub {
     owner = "satisfactorymodding";
     repo = "SatisfactoryModManager";
     tag = "v${version}";
-    hash = "sha256-DayFHFNKmYgH+LfXbQ/7h57Rw0iqtu3/snbyDd/EfkI=";
+    hash = "sha256-X8uky9+FhtaAHMY6XrvTZTo3mILcWnlrjq/1SJ9UBkw=";
   };
 
   patches = [
@@ -79,7 +79,7 @@ buildGoModule rec {
 
   proxyVendor = true;
 
-  vendorHash = "sha256-LvDftUsmvrIY2WkC2pFxRasUGwytEE6ObhzDlrdgpB4=";
+  vendorHash = "sha256-a8o69vrW6TfrYmBRlSNE4NqemJUBFQilsVj+qwLYcbo=";
 
   buildPhase = ''
     runHook preBuild
