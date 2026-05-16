From: =?utf-8?q?L=C3=A9ana?= <leana.jiang+git@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/ly: validate configuration
Date: Sat, 16 May 2026 19:25:52 +0000
Message-ID: <521064.patch.0c1545606d66@nixpkgs.nixlore.dev>
In-Reply-To: <521064@nixpkgs.nixlore.dev>
References: <521064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521064/commits/0c1545606d66ffc97e898fc20c405e5ba1a5e0f6
X-GitHub-Login: leana8959
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/display-managers/ly.nix | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/display-managers/ly.nix b/nixos/modules/services/display-managers/ly.nix
index c2cecc1d239c..f3ff9d84fe25 100644
--- a/nixos/modules/services/display-managers/ly.nix
+++ b/nixos/modules/services/display-managers/ly.nix
@@ -58,8 +58,17 @@ let
 
   finalConfig = defaultConfig // cfg.settings;
 
-  cfgFile = iniFmt.generate "config.ini" { globalSection = finalConfig; };
-
+  cfgFile =
+    let
+      origCfgFile = iniFmt.generate "unvalidated-config.ini" { globalSection = finalConfig; };
+    in
+    pkgs.runCommandLocal "config.ini" { } ''
+      cat ${origCfgFile} > $out
+      if ! ${lib.getExe ly} --validate-config $out; then
+        echo "Your generated configuration for ly the display manager is invalid."
+        exit 1
+      fi
+    '';
 in
 {
   options = {
