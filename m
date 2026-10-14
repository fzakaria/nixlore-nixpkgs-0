From: "glyph" <mail@apophenic.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 54/56] nixos/fluxer: fixup seaweedfs service
Date: Wed, 14 Oct 2026 17:11:22 +0000
Message-ID: <574069.patch.2c4bba2a82e0@nixpkgs.nixlore.dev>
In-Reply-To: <574069@nixpkgs.nixlore.dev>
References: <574069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574069/commits/2c4bba2a82e05fad8fff82c49f616dfb037ec205
X-GitHub-Login: strangeglyph
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/web-apps/fluxer/default.nix      | 26 ++++++++++++-------
 .../services/web-apps/fluxer/media-proxy.nix  |  2 +-
 .../services/web-apps/fluxer/seaweedfs.nix    | 14 +++++-----
 3 files changed, 24 insertions(+), 18 deletions(-)

diff --git a/nixos/modules/services/web-apps/fluxer/default.nix b/nixos/modules/services/web-apps/fluxer/default.nix
index 0400ba6a1eef..be5107b5c1d4 100644
--- a/nixos/modules/services/web-apps/fluxer/default.nix
+++ b/nixos/modules/services/web-apps/fluxer/default.nix
@@ -661,7 +661,19 @@ in
       meilisearch = {
         enable = lib.mkEnableOption "Meilisearch for use with fluxer";
       };
-      seaweedfs.enable = lib.mkEnableOption "SeaweedFS for use with fluxer";
+      seaweedfs = {
+        enable = lib.mkEnableOption "SeaweedFS for use with fluxer";
+        admin_user_file = lib.mkOption {
+          description = "File containing the admin username for seaweedfs. Ephemeral";
+          type = types.path;
+          default = "/run/fluxer/generated/s3_admin_user";
+        };
+        admin_pass_file = lib.mkOption {
+          description = "File containing the admin password for seaweedfs. Ephemeral";
+          type = types.path;
+          default = "/run/fluxer/generated/s3_admin_pass";
+        };
+      };
       livekit = {
         enable = lib.mkEnableOption "Livekit for use with fluxer";
       };
@@ -978,6 +990,8 @@ in
         openssl rand -hex 64 | tr -d "\n" > $RUNTIME_DIRECTORY/media_key
         openssl rand -hex 64 | tr -d "\n" > $RUNTIME_DIRECTORY/s3_access_key
         openssl rand -hex 64 | tr -d "\n" > $RUNTIME_DIRECTORY/s3_secret_key
+        openssl rand -hex 64 | tr -d "\n" > $RUNTIME_DIRECTORY/s3_admin_user
+        openssl rand -hex 64 | tr -d "\n" > $RUNTIME_DIRECTORY/s3_admin_pass
         openssl rand -hex 64 | tr -d "\n" > $RUNTIME_DIRECTORY/meilisearch_master_key
         openssl rand -hex 64 | tr -d "\n" > $RUNTIME_DIRECTORY/setup_token
 
@@ -1096,8 +1110,7 @@ in
         ssl = mkIf cfg.aux.pgsql.enable "false";
       };
       s3 = {
-        # TODO change when switching out seaweedfs module
-        endpoint = mkIf cfg.aux.seaweedfs.enable "http://192.168.0.130:8333";
+        endpoint = mkIf cfg.aux.seaweedfs.enable "http://127.0.0.1:8333";
         region = mkIf cfg.aux.seaweedfs.enable "local";
         read_signed = true;
         bucket = {
@@ -1106,8 +1119,6 @@ in
           reports = mkDefault "fluxer-reports";
           harvests = mkDefault "fluxer-harvests";
         };
-        #access_key_id = cfg.settings.s3.access_key;
-        #secret_access_key = cfg.settings.s3.secret_key;
       };
       search = mkIf cfg.aux.meilisearch.enable {
         engine = "meilisearch";
@@ -1124,10 +1135,5 @@ in
     services.fluxer.unfurl.shard.settings = {
       media_proxy.endpoint = cfg.settings.internal.media_proxy_endpoint;
     };
-
-    # Because gifs-shard uses yet another different set of env vars
-    services.fluxer.gifs.shard.settings = {
-      #media.endpoint = cfg.settings.internal.media_proxy_endpoint;
-    };
   };
 }
diff --git a/nixos/modules/services/web-apps/fluxer/media-proxy.nix b/nixos/modules/services/web-apps/fluxer/media-proxy.nix
index 998c160d2277..930a1644556d 100644
--- a/nixos/modules/services/web-apps/fluxer/media-proxy.nix
+++ b/nixos/modules/services/web-apps/fluxer/media-proxy.nix
@@ -21,7 +21,7 @@ in
       (propagateDefaults 1500 cfg.settings)
       {
         media_proxy = {
-          host = "127.0.0.1"; # TODO verify
+          host = "127.0.0.1";
           mode = lib.mkDefault "upload";
           storage_backend = lib.mkDefault "s3";
         };
diff --git a/nixos/modules/services/web-apps/fluxer/seaweedfs.nix b/nixos/modules/services/web-apps/fluxer/seaweedfs.nix
index 4d60179f57f6..5d3e474afcb1 100644
--- a/nixos/modules/services/web-apps/fluxer/seaweedfs.nix
+++ b/nixos/modules/services/web-apps/fluxer/seaweedfs.nix
@@ -1,5 +1,3 @@
-# TODO for testing, remove before merging
-# (and maybe wait for a seaweedfs module in nixos)
 {
   settingsToEnvVars,
   loadCredential,
@@ -21,10 +19,9 @@ in
       enable = true;
       wantedBy = [ "network-online.target" ];
       script = ''
-        set -ux
+        set -u
         set -o pipefail
 
-
         cat > $RUNTIME_DIRECTORY/config.json <<EOF
         {
           "identities": [
@@ -42,8 +39,8 @@ in
         }
         EOF
 
-        ADMIN_USER="$(cat $CREDENTIALS_DIRECTORY/FLUXER_S3_ADMIN_USER_FILE)"
-        ADMIN_PASS="$(cat $CREDENTIALS_DIRECTORY/FLUXER_S3_ADMIN_PASS_FILE)"
+        ADMIN_USER="$(cat $CREDENTIALS_DIRECTORY/s3_admin_user)"
+        ADMIN_PASS="$(cat $CREDENTIALS_DIRECTORY/s3_admin_pass)"
 
         ${lib.getExe pkgs.seaweedfs} mini \
           -s3 \
@@ -62,7 +59,10 @@ in
         RuntimeDirectory = "seaweedfs";
         RuntimeDirectoryMode = "0700";
         DynamicUser = true;
-        LoadCredential = loadCredential cfg.settings;
+        LoadCredential = (loadCredential cfg.settings) ++ [
+          "s3_admin_user:${cfg.aux.seaweedfs.admin_user_file}"
+          "s3_admin_pass:${cfg.aux.seaweedfs.admin_pass_file}"
+        ];
       };
     };
   };
