From: "Julien Moutinho" <julm@sourcephile.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/26] bonfire: fix `WITH_FORKS` renamed to `WITH_CLONES`
Date: Fri, 07 Aug 2026 02:46:02 +0000
Message-ID: <550073.patch.69bdbd7638df@nixpkgs.nixlore.dev>
In-Reply-To: <550073@nixpkgs.nixlore.dev>
References: <550073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550073/commits/69bdbd7638df3e0aa970721f671d86aad162ed60
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See: https://github.com/bonfire-networks/bonfire-app/issues/1651#issuecomment-6614632564
---
 .../bo/bonfire/extensions/ember/deps.nix      | 126 +++++++++++++++++-
 .../bonfire/extensions/open_science/deps.nix  |  62 ++++++++-
 .../bo/bonfire/extensions/social/deps.nix     |  59 +++++++-
 pkgs/by-name/bo/bonfire/generic.nix           |   4 +-
 pkgs/by-name/bo/bonfire/mix-update.nix        |   1 -
 5 files changed, 244 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/bo/bonfire/extensions/ember/deps.nix b/pkgs/by-name/bo/bonfire/extensions/ember/deps.nix
index 3e1d73887298..b19aeace8bf0 100644
--- a/pkgs/by-name/bo/bonfire/extensions/ember/deps.nix
+++ b/pkgs/by-name/bo/bonfire/extensions/ember/deps.nix
@@ -2174,8 +2174,8 @@ let
             src = fetchFromGitHub {
               owner = "code-supply";
               repo = "deps_nix";
-              rev = "8ecd7ff6ab480fb8ee10768d60c7bb8e08978c29";
-              hash = "sha256-i3pMoWrKzBRZo77xFcCmjck4BngChPO8xPNTokuSVIk=";
+              rev = "0738af602ab04d8fd1ad59ba4d765ec3222ff199";
+              hash = "sha256-c98zvGFsJVEK4QWTo+zQlN+vENewRNhecsTPaP0JPRo=";
             };
 
             beamDeps = [
@@ -2491,6 +2491,128 @@ let
         in
         drv;
 
+      ember =
+        let
+          version = "0.0.1";
+          drv = buildMix {
+            inherit version;
+            name = "ember";
+            appConfigPath = ./config;
+
+            src = fetchFromGitHub {
+              owner = "bonfire-networks";
+              repo = "ember";
+              rev = "151925c7d9525588e58c3f61f8b0f8c2c9e9106c";
+              hash = "sha256-ssUM9tBs1sJfiCcswfaLtEClYEKLKPTZ05SYOWwDWTQ=";
+            };
+
+            beamDeps = [
+              bonfire_common
+              bonfire_ui_common
+              activity_pub
+              bonfire_mailer
+              bonfire_epics
+              bonfire_ecto
+              bonfire_fail
+              bonfire_data_assort
+              bonfire_boundaries
+              bonfire_ui_boundaries
+              bonfire_federate_activitypub
+              bonfire_data_access_control
+              bonfire_data_activity_pub
+              bonfire_data_identity
+              bonfire_data_social
+              bonfire_data_edges
+              bonfire_editor_milkdown
+              bonfire_articles
+              bonfire_me
+              bonfire_ui_me
+              bonfire_social
+              bonfire_social_graph
+              bonfire_posts
+              bonfire_ui_social
+              bonfire_ui_social_graph
+              bonfire_ui_posts
+              bonfire_ui_moderation
+              bonfire_ui_reactions
+              bonfire_tag
+              bonfire_classify
+              bonfire_notify
+              bonfire_files
+              ecto_sparkles
+              needle
+              needle_uid
+              needle_ulid
+              ex_ulid
+              untangle
+              iconify_ex
+              entrepot
+              entrepot_ecto
+              nodeinfo
+              emote
+              paginator
+              voodoo
+              paper_trail
+              arrows
+              ex_cldr
+              surface
+              phoenix
+              phoenix_live_view
+              phoenix_view
+              plug_crypto
+              plug_cowboy
+              cowboy
+              gettext
+              bandit
+              orion
+              ecto
+              ecto_sql
+              postgrex
+              ecto_psql_extras
+              db_connection
+              ex_aws_s3
+              ex_marcel
+              req
+              finch
+              httpoison
+              jason
+              poison
+              timex
+              solid
+              mime
+              oban
+              sourceror
+              owl
+              mogrify
+              cachex
+              sizeable
+              geo
+              recase
+              uniq
+              rustler_precompiled
+              decimal
+              floki
+              faker_fork
+              text
+              text_corpus_udhr
+              hackney
+              idna
+              opentelemetry_process_propagator
+              opentelemetry_exporter
+              opentelemetry_semantic_conventions
+              telemetry_metrics
+              telemetry
+              telemetry_poller
+              sentry
+              oban_web
+              absinthe
+              bonfire_api_graphql
+              absinthe_client
+            ];
+          };
+        in
+        drv.override (workarounds.rustlerPrecompiled { } drv);
+
       emote =
         let
           version = "0.1.1";
diff --git a/pkgs/by-name/bo/bonfire/extensions/open_science/deps.nix b/pkgs/by-name/bo/bonfire/extensions/open_science/deps.nix
index d9c639438181..90599c7edeca 100644
--- a/pkgs/by-name/bo/bonfire/extensions/open_science/deps.nix
+++ b/pkgs/by-name/bo/bonfire/extensions/open_science/deps.nix
@@ -2731,8 +2731,8 @@ let
             src = fetchFromGitHub {
               owner = "code-supply";
               repo = "deps_nix";
-              rev = "8ecd7ff6ab480fb8ee10768d60c7bb8e08978c29";
-              hash = "sha256-i3pMoWrKzBRZo77xFcCmjck4BngChPO8xPNTokuSVIk=";
+              rev = "0738af602ab04d8fd1ad59ba4d765ec3222ff199";
+              hash = "sha256-c98zvGFsJVEK4QWTo+zQlN+vENewRNhecsTPaP0JPRo=";
             };
 
             beamDeps = [
@@ -5922,6 +5922,64 @@ let
         in
         drv;
 
+      open_science =
+        let
+          version = "0.0.1";
+          drv = buildMix {
+            inherit version;
+            name = "open_science";
+            appConfigPath = ./config;
+
+            src = fetchFromGitHub {
+              owner = "bonfire-networks";
+              repo = "open_science";
+              rev = "f1fd95e70bd943b6668a590df2aafed9bf294e1d";
+              hash = "sha256-/224GpK6OCUJXhPwM62S65+i8q16cXFSRLn6G+egbeA=";
+            };
+
+            beamDeps = [
+              ember
+              community
+              bonfire_open_science
+              bonfire_messages
+              bonfire_ui_messages
+              bonfire_ui_reactions
+              bonfire_classify
+              bonfire_search
+              bonfire_invite_links
+              bonfire_data_shared_user
+              bonfire_api_graphql
+              bonfire_open_id
+              bonfire_articles
+              bonfire_poll
+              bonfire_ui_groups
+              bonfire_ui_topics
+              bonfire_geolocate
+              bonfire_translation
+              mfm_parser
+              forecastr
+              activity_pub
+              ecto_sparkles
+              needle
+              needle_uid
+              needle_ulid
+              ex_ulid
+              bonfire_community_rules
+              absinthe
+              eqrcode
+              geo_postgis
+              geo
+              phoenix
+              phoenix_live_view
+              owl
+              httpoison
+              poison
+              rustler_precompiled
+            ];
+          };
+        in
+        drv.override (workarounds.rustlerPrecompiled { } drv);
+
       openid_connect =
         let
           version = "1.0.1";
diff --git a/pkgs/by-name/bo/bonfire/extensions/social/deps.nix b/pkgs/by-name/bo/bonfire/extensions/social/deps.nix
index 23f07a869aa6..df39cc11f529 100644
--- a/pkgs/by-name/bo/bonfire/extensions/social/deps.nix
+++ b/pkgs/by-name/bo/bonfire/extensions/social/deps.nix
@@ -2541,8 +2541,8 @@ let
             src = fetchFromGitHub {
               owner = "code-supply";
               repo = "deps_nix";
-              rev = "8ecd7ff6ab480fb8ee10768d60c7bb8e08978c29";
-              hash = "sha256-i3pMoWrKzBRZo77xFcCmjck4BngChPO8xPNTokuSVIk=";
+              rev = "0738af602ab04d8fd1ad59ba4d765ec3222ff199";
+              hash = "sha256-c98zvGFsJVEK4QWTo+zQlN+vENewRNhecsTPaP0JPRo=";
             };
 
             beamDeps = [
@@ -6935,6 +6935,61 @@ let
         in
         drv;
 
+      social =
+        let
+          version = "0.0.1";
+          drv = buildMix {
+            inherit version;
+            name = "social";
+            appConfigPath = ./config;
+
+            src = fetchFromGitHub {
+              owner = "bonfire-networks";
+              repo = "social";
+              rev = "1f41e113bf75c6418f82e4daf4dc0f277d13711a";
+              hash = "sha256-1eD5AlxDVIawxbcw51pUvpjP9tKuTsZf7aJxibQhzXM=";
+            };
+
+            beamDeps = [
+              ember
+              bonfire_messages
+              bonfire_ui_messages
+              bonfire_ui_reactions
+              bonfire_classify
+              bonfire_search
+              bonfire_invite_links
+              bonfire_data_shared_user
+              bonfire_api_graphql
+              bonfire_open_id
+              bonfire_articles
+              bonfire_poll
+              bonfire_geolocate
+              bonfire_translation
+              mfm_parser
+              forecastr
+              activity_pub
+              ecto_sparkles
+              needle
+              needle_uid
+              needle_ulid
+              ex_ulid
+              bonfire_community_rules
+              absinthe
+              eqrcode
+              geo_postgis
+              geo
+              phoenix
+              phoenix_live_view
+              owl
+              httpoison
+              poison
+              rustler_precompiled
+              igniter
+            ];
+          };
+        in
+        drv.override (workarounds.rustlerPrecompiled { } drv);
+
       solid =
         let
           version = "0.18.0";
diff --git a/pkgs/by-name/bo/bonfire/generic.nix b/pkgs/by-name/bo/bonfire/generic.nix
index 0f76f25b75fd..93e6fce63424 100644
--- a/pkgs/by-name/bo/bonfire/generic.nix
+++ b/pkgs/by-name/bo/bonfire/generic.nix
@@ -50,7 +50,9 @@ beamPkgs.mixRelease (
         WITH_AI = "1";
         WITH_IMAGE_VIX = "1";
         WITH_GIT_DEPS = "1";
-        WITH_FORKS = "0";
+        # Explanation: without this the extensions are not included in the `deps.nix`
+        # by deps_nix because the logic in `mix.exs` uses a `path` dependency instead of `git` one.
+        WITH_CLONES = "0";
         WITH_DOCKER = "no";
         COMPILE_ALL_LOCALES = "no";
 
diff --git a/pkgs/by-name/bo/bonfire/mix-update.nix b/pkgs/by-name/bo/bonfire/mix-update.nix
index 303fb8effb80..8ced6fe1c941 100644
--- a/pkgs/by-name/bo/bonfire/mix-update.nix
+++ b/pkgs/by-name/bo/bonfire/mix-update.nix
@@ -36,7 +36,6 @@ beamPkgs.mixRelease (
     postPatch =
       packageAttrs.postPatch or ""
       + lib.concatStringsSep "\n" [
-        # Applies: manuals/Contributor/Why_to/develop/a_package/using_Elixir/with_deps_nix.md
         ''
           substituteInPlace mix.exs \
               --replace-fail \
