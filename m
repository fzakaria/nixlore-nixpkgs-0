From: "Marcel" <me@m4rc3l.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mopidy: migrate to rfc42
Date: Sat, 27 Sep 2025 09:59:20 +0000
Message-ID: <446598.patch.87897caee2d7@nixpkgs.nixlore.dev>
In-Reply-To: <446598@nixpkgs.nixlore.dev>
References: <446598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446598/commits/87897caee2d7d31fa2f870c38070dd05f47e77ce
X-GitHub-Login: MarcelCoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/audio/mopidy.nix | 23 +++++++++++++++--------
 1 file changed, 15 insertions(+), 8 deletions(-)

diff --git a/nixos/modules/services/audio/mopidy.nix b/nixos/modules/services/audio/mopidy.nix
index 51065c0bf0bf..1ec1950a0970 100644
--- a/nixos/modules/services/audio/mopidy.nix
+++ b/nixos/modules/services/audio/mopidy.nix
@@ -4,12 +4,14 @@
   pkgs,
   ...
 }:
+
 let
   uid = config.ids.uids.mopidy;
   gid = config.ids.gids.mopidy;
   cfg = config.services.mopidy;
+  settingsFormat = pkgs.formats.ini { };
 
-  mopidyConf = pkgs.writeText "mopidy.conf" cfg.configuration;
+  mopidyConf = settingsFormat.generate "mopidy.conf" cfg.settings;
 
   mopidyEnv = pkgs.buildEnv {
     name = "mopidy-with-extensions-${pkgs.mopidy.version}";
@@ -24,11 +26,14 @@ let
   };
 in
 {
+  imports = [
+    (lib.mkRemovedOptionModule [ "services" "mopidy" "configuration" ] ''
+      Use RFC42-style services.mopidy.settings instead.
+    '')
+  ];
 
   options = {
-
     services.mopidy = {
-
       enable = lib.mkEnableOption "Mopidy, a music player daemon";
 
       dataDir = lib.mkOption {
@@ -48,11 +53,15 @@ in
         '';
       };
 
-      configuration = lib.mkOption {
-        default = "";
-        type = lib.types.lines;
+      settings = lib.mkOption {
+        inherit (settingsFormat) type;
+        example.mpd = {
+          enabled = true;
+          hostname = "::";
+        };
         description = ''
           The configuration that Mopidy should use.
+          See the upstream documentation <https://docs.mopidy.com/stable/config/> for details.
         '';
       };
 
@@ -67,8 +76,6 @@ in
     };
   };
 
-  ###### implementation
-
   config = lib.mkIf cfg.enable {
 
     systemd.tmpfiles.settings."10-mopidy".${cfg.dataDir}.d = {
