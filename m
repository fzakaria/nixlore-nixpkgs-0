From: "Arian van Putten" <arian.vanputten@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/bootspec: Modularly include bootspec in top-level derivation
Date: Thu, 13 Nov 2025 19:43:39 +0000
Message-ID: <461347.patch.88591f7346e4@nixpkgs.nixlore.dev>
In-Reply-To: <461347@nixpkgs.nixlore.dev>
References: <461347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461347/commits/88591f7346e4689dc04b27927776a64e221517db
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This decouples the bootspec module from the top-level module
---
 nixos/modules/system/activation/bootspec.nix  | 9 ++++++++-
 nixos/modules/system/activation/top-level.nix | 5 -----
 2 files changed, 8 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/system/activation/bootspec.nix b/nixos/modules/system/activation/bootspec.nix
index c625b91ec1e2..89483bcb73b1 100644
--- a/nixos/modules/system/activation/bootspec.nix
+++ b/nixos/modules/system/activation/bootspec.nix
@@ -101,7 +101,7 @@ in
     enable =
       lib.mkEnableOption "the generation of RFC-0125 bootspec in $system/boot.json, e.g. /run/current-system/boot.json"
       // {
-        default = true;
+        default = !config.boot.isContainer;
         internal = true;
       };
     enableValidation = lib.mkEnableOption ''
@@ -144,4 +144,11 @@ in
       default = schemas.v1.filename;
     };
   };
+
+  config = lib.mkIf cfg.enable {
+    system.systemBuilderCommands = ''
+      ${cfg.writer}
+      ${lib.optionalString cfg.enableValidation ''${cfg.validator} "$out/${cfg.filename}"''}
+    '';
+  };
 }
diff --git a/nixos/modules/system/activation/top-level.nix b/nixos/modules/system/activation/top-level.nix
index f09bd38aa393..e5936b38fd5d 100644
--- a/nixos/modules/system/activation/top-level.nix
+++ b/nixos/modules/system/activation/top-level.nix
@@ -48,11 +48,6 @@ let
     ${config.system.systemBuilderCommands}
 
     cp "$extraDependenciesPath" "$out/extra-dependencies"
-
-    ${optionalString (!config.boot.isContainer && config.boot.bootspec.enable) ''
-      ${config.boot.bootspec.writer}
-      ${optionalString config.boot.bootspec.enableValidation ''${config.boot.bootspec.validator} "$out/${config.boot.bootspec.filename}"''}
-    ''}
   '';
 
   # Putting it all together.  This builds a store path containing
