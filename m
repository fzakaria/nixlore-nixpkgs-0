From: "glyph" <mail@apophenic.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 40/56] nixos/fluxer: add package option
Date: Wed, 14 Oct 2026 17:11:08 +0000
Message-ID: <574069.patch.47fae54f8f84@nixpkgs.nixlore.dev>
In-Reply-To: <574069@nixpkgs.nixlore.dev>
References: <574069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574069/commits/47fae54f8f84de0c4ed568d054f828a683aeea2e
X-GitHub-Login: strangeglyph
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/fluxer/admin.nix   |  4 ++--
 nixos/modules/services/networking/fluxer/api.nix     |  6 +++---
 .../modules/services/networking/fluxer/app-proxy.nix |  4 ++--
 nixos/modules/services/networking/fluxer/default.nix |  5 +++--
 nixos/modules/services/networking/fluxer/gateway.nix |  6 ++----
 .../services/networking/fluxer/media-proxy.nix       |  6 +++---
 nixos/modules/services/networking/fluxer/push.nix    |  4 ++--
 .../modules/services/networking/fluxer/seaweedfs.nix | 12 ++++++++----
 nixos/modules/services/networking/fluxer/svc.nix     |  6 +++---
 9 files changed, 28 insertions(+), 25 deletions(-)

diff --git a/nixos/modules/services/networking/fluxer/admin.nix b/nixos/modules/services/networking/fluxer/admin.nix
index d24ef0c71959..705cdb58660c 100644
--- a/nixos/modules/services/networking/fluxer/admin.nix
+++ b/nixos/modules/services/networking/fluxer/admin.nix
@@ -6,13 +6,13 @@
 }:
 {
   config,
-  pkgs,
   lib,
   ...
 }:
 let
   inherit (lib) mkIf;
   cfg = config.services.fluxer;
+  fluxer-server = cfg.package;
 in
 {
   config = {
@@ -35,7 +35,7 @@ in
             set -u
             export HOME="$STATE_DIRECTORY"
 
-            ${lib.getExe pkgs.fluxer-server.admin}
+            ${fluxer-server}/bin/fluxer-admin
           '';
 
           serviceConfig = {
diff --git a/nixos/modules/services/networking/fluxer/api.nix b/nixos/modules/services/networking/fluxer/api.nix
index 02c698b0f2f7..d3e7eb5e83a4 100644
--- a/nixos/modules/services/networking/fluxer/api.nix
+++ b/nixos/modules/services/networking/fluxer/api.nix
@@ -6,13 +6,13 @@
 }:
 {
   config,
-  pkgs,
   lib,
   ...
 }:
 let
   inherit (lib) mkIf;
   cfg = config.services.fluxer;
+  fluxer-server = cfg.package;
 in
 {
   config = {
@@ -56,7 +56,7 @@ in
           script = ''
             export HOME="$STATE_DIRECTORY"
 
-            ${lib.getExe pkgs.fluxer-server.api}
+            ${fluxer-server}/bin/fluxer-api
           '';
 
           serviceConfig = {
@@ -106,7 +106,7 @@ in
             set -u
             export HOME="$STATE_DIRECTORY"
 
-            ${pkgs.fluxer-server.api}/bin/fluxer-api-worker
+            ${fluxer-server}/bin/fluxer-api-worker
           '';
 
           serviceConfig = {
diff --git a/nixos/modules/services/networking/fluxer/app-proxy.nix b/nixos/modules/services/networking/fluxer/app-proxy.nix
index 8d13ee5a5f48..a004a71a76d8 100644
--- a/nixos/modules/services/networking/fluxer/app-proxy.nix
+++ b/nixos/modules/services/networking/fluxer/app-proxy.nix
@@ -6,13 +6,13 @@
 }:
 {
   config,
-  pkgs,
   lib,
   ...
 }:
 let
   inherit (lib) mkIf;
   cfg = config.services.fluxer;
+  fluxer-server = cfg.package;
 in
 {
   config = {
@@ -39,7 +39,7 @@ in
 
           script = ''
             set -u
-            ${lib.getExe pkgs.fluxer-server.app-proxy}
+            ${fluxer-server}/bin/fluxer-app-proxy
           '';
 
           serviceConfig = {
diff --git a/nixos/modules/services/networking/fluxer/default.nix b/nixos/modules/services/networking/fluxer/default.nix
index 836c6656ae8e..5a2e3b8057d6 100644
--- a/nixos/modules/services/networking/fluxer/default.nix
+++ b/nixos/modules/services/networking/fluxer/default.nix
@@ -239,6 +239,7 @@ in
 
   options.services.fluxer = {
     enable = lib.mkEnableOption "Fluxer Instant Messaging and VoIP Platform";
+    package = lib.mkPackageOption pkgs "fluxer-server" { };
     openFirewall = lib.mkOption {
       description = ''
         Open the ports required for fluxer, specifically:
@@ -602,7 +603,7 @@ in
 
           @staticAssets path /web/* /emoji/* /libs/* /avatars/* /badges/* /desktop/*
           handle @staticAssets {
-            root * ${pkgs.fluxer-server.static}/share/fluxer-static
+            root * ${cfg.package}/share/fluxer-static
 
             @hidden path /.*
             respond @hidden "Not Found" 404
@@ -683,7 +684,7 @@ in
         };
 
         locations."~ ^/(web|emoji|libs|avatars|badges|desktop)/" = {
-          root = "${pkgs.fluxer-server.static}/share/fluxer-static/";
+          root = "${cfg.package}/share/fluxer-static/";
           extraConfig = ''
             add_header X-Content-Type-Options nosniff;
             add_header Referrer-Policy strict-origin-when-cross-origin;
diff --git a/nixos/modules/services/networking/fluxer/gateway.nix b/nixos/modules/services/networking/fluxer/gateway.nix
index f9f54c15064d..56ab7936abb3 100644
--- a/nixos/modules/services/networking/fluxer/gateway.nix
+++ b/nixos/modules/services/networking/fluxer/gateway.nix
@@ -6,13 +6,13 @@
 }:
 {
   config,
-  pkgs,
   lib,
   ...
 }:
 let
   inherit (lib) mkIf;
   cfg = config.services.fluxer;
+  fluxer-server = cfg.package;
 in
 {
   config = {
@@ -47,9 +47,7 @@ in
 
           script = ''
             set -u
-            export PATH=$PATH:${pkgs.gawk}/bin:${pkgs.gnugrep}/bin:${pkgs.coreutils}/bin
-
-            ${lib.getExe pkgs.fluxer-server.gateway}
+            ${fluxer-server}/bin/fluxer-gateway
           '';
 
           serviceConfig = {
diff --git a/nixos/modules/services/networking/fluxer/media-proxy.nix b/nixos/modules/services/networking/fluxer/media-proxy.nix
index 2852f69a43f5..af88aa10da97 100644
--- a/nixos/modules/services/networking/fluxer/media-proxy.nix
+++ b/nixos/modules/services/networking/fluxer/media-proxy.nix
@@ -6,19 +6,19 @@
 }:
 {
   config,
-  pkgs,
   lib,
   ...
 }:
 let
   inherit (lib) mkIf;
   cfg = config.services.fluxer;
+  fluxer-server = cfg.package;
 in
 {
   config = {
     services.fluxer.media-proxy.settings = {
       media_proxy = {
-        host = "127.0.0.1";
+        host = "127.0.0.1"; # TODO verify
         mode = lib.mkDefault "upload";
         storage_backend = lib.mkDefault "s3";
       };
@@ -45,7 +45,7 @@ in
 
           script = ''
             set -u
-            ${lib.getExe (pkgs.fluxer-server.media-proxy.overrideAttrs { doCheck = false; })}
+            ${fluxer-server}/bin/fluxer-media-proxy
           '';
 
           serviceConfig = {
diff --git a/nixos/modules/services/networking/fluxer/push.nix b/nixos/modules/services/networking/fluxer/push.nix
index 8ed3981a8525..f71236031471 100644
--- a/nixos/modules/services/networking/fluxer/push.nix
+++ b/nixos/modules/services/networking/fluxer/push.nix
@@ -6,13 +6,13 @@
 }:
 {
   config,
-  pkgs,
   lib,
   ...
 }:
 let
   inherit (lib) mkIf;
   cfg = config.services.fluxer;
+  fluxer-server = cfg.package;
 in
 {
   config = {
@@ -37,7 +37,7 @@ in
 
           script = ''
             set -u
-            ${lib.getExe pkgs.fluxer-server.push};
+            ${fluxer-server}/bin/fluxer-push;
           '';
 
           serviceConfig = {
diff --git a/nixos/modules/services/networking/fluxer/seaweedfs.nix b/nixos/modules/services/networking/fluxer/seaweedfs.nix
index d5deead425d6..4d60179f57f6 100644
--- a/nixos/modules/services/networking/fluxer/seaweedfs.nix
+++ b/nixos/modules/services/networking/fluxer/seaweedfs.nix
@@ -1,5 +1,5 @@
 # TODO for testing, remove before merging
-# (and wait for a seaweedfs module in nixos)
+# (and maybe wait for a seaweedfs module in nixos)
 {
   settingsToEnvVars,
   loadCredential,
@@ -21,7 +21,8 @@ in
       enable = true;
       wantedBy = [ "network-online.target" ];
       script = ''
-        set -u
+        set -ux
+        set -o pipefail
 
 
         cat > $RUNTIME_DIRECTORY/config.json <<EOF
@@ -41,13 +42,16 @@ in
         }
         EOF
 
+        ADMIN_USER="$(cat $CREDENTIALS_DIRECTORY/FLUXER_S3_ADMIN_USER_FILE)"
+        ADMIN_PASS="$(cat $CREDENTIALS_DIRECTORY/FLUXER_S3_ADMIN_PASS_FILE)"
+
         ${lib.getExe pkgs.seaweedfs} mini \
           -s3 \
           -dir="$STATE_DIRECTORY" \
           -master.telemetry=false \
           -bucket=${lib.join "," (lib.attrValues cfg.settings.s3.bucket)} \
-          -admin.user="$(cat $CREDENTIALS_DIRECTORY/FLUXER_S3_ADMIN_USER)" \
-          -admin.password="$(cat $CREDENTIALS_DIRECTORY/FLUXER_S3_ADMIN_PASS)" \
+          -admin.user="$ADMIN_USER" \
+          -admin.password="$ADMIN_PASS" \
           -s3.config="$RUNTIME_DIRECTORY/config.json"
       '';
 
diff --git a/nixos/modules/services/networking/fluxer/svc.nix b/nixos/modules/services/networking/fluxer/svc.nix
index dbb24585f15c..f2888fda08e3 100644
--- a/nixos/modules/services/networking/fluxer/svc.nix
+++ b/nixos/modules/services/networking/fluxer/svc.nix
@@ -11,7 +11,6 @@
   defaultPort ? 8090,
 }:
 {
-  pkgs,
   config,
   lib,
   ...
@@ -19,6 +18,7 @@
 let
   inherit (lib) mkIf;
   cfg = config.services.fluxer;
+  fluxer-server = cfg.package;
   hasFluxerUserDef = cfg.${name}.shard ? user && cfg.${name}.shard.user == "fluxer";
   hasUserDef = cfg.${name}.shard ? user && cfg.${name}.shard.user != null;
 in
@@ -71,7 +71,7 @@ in
 
           script = ''
             set -u
-            ${lib.getExe pkgs.fluxer-server.${name}}
+            ${fluxer-server}/bin/fluxer-${name}
           '';
 
           serviceConfig = {
@@ -102,7 +102,7 @@ in
 
           script = ''
             set -u
-            ${lib.getExe pkgs.fluxer-server.${name}}
+            ${fluxer-server}/bin/fluxer-${name}
           '';
 
           serviceConfig = {
