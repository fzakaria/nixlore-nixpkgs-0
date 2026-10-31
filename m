From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/litestream: set restartTriggers
Date: Sat, 31 Oct 2026 17:43:09 +0000
Message-ID: <581478.patch.448bd2c53628@nixpkgs.nixlore.dev>
In-Reply-To: <581478@nixpkgs.nixlore.dev>
References: <581478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581478/commits/448bd2c53628826367c0fb50c46732b97df756e2
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/network-filesystems/litestream/default.nix   | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/services/network-filesystems/litestream/default.nix b/nixos/modules/services/network-filesystems/litestream/default.nix
index 487ee36a81f1..c2683d99fba0 100644
--- a/nixos/modules/services/network-filesystems/litestream/default.nix
+++ b/nixos/modules/services/network-filesystems/litestream/default.nix
@@ -7,6 +7,7 @@
 let
   cfg = config.services.litestream;
   settingsFormat = pkgs.formats.yaml { };
+  settingsFile = settingsFormat.generate "litestream-config.yaml" cfg.settings;
 in
 {
   options.services.litestream = {
@@ -65,16 +66,13 @@ in
 
   config = lib.mkIf cfg.enable {
     environment.systemPackages = [ cfg.package ];
-    environment.etc = {
-      "litestream.yml" = {
-        source = settingsFormat.generate "litestream-config.yaml" cfg.settings;
-      };
-    };
+    environment.etc."litestream.yml".source = settingsFile;
 
     systemd.services.litestream = {
       description = "Litestream";
       wantedBy = [ "multi-user.target" ];
       after = [ "network.target" ];
+      restartTriggers = [ settingsFile ];
       serviceConfig = {
         EnvironmentFile = lib.mkIf (cfg.environmentFile != null) cfg.environmentFile;
         ExecStart = "${cfg.package}/bin/litestream replicate";
