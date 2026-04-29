From: "n0099" <git@n0099.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] vscode-utils.buildVscode{,Marketplace}Extension: add drv arg `defaultConfig` for setting the default value of a extension config to a package's `meta.mainProgram` or arbitary value
Date: Wed, 29 Apr 2026 15:00:20 +0000
Message-ID: <514753.patch.492dc2e7083c@nixpkgs.nixlore.dev>
In-Reply-To: <514753@nixpkgs.nixlore.dev>
References: <514753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514753/commits/492dc2e7083c8562ec0cbe8861561d8c86799dfa
X-GitHub-Login: n0099
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../vscode/extensions/vscode-utils.nix        | 34 ++++++++++++++++++-
 1 file changed, 33 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/vscode/extensions/vscode-utils.nix b/pkgs/applications/editors/vscode/extensions/vscode-utils.nix
index 67cc36a9e06b..82509c062747 100644
--- a/pkgs/applications/editors/vscode/extensions/vscode-utils.nix
+++ b/pkgs/applications/editors/vscode/extensions/vscode-utils.nix
@@ -8,8 +8,8 @@
   buildPackages,
   unzip,
   makeSetupHook,
-  writeScript,
   jq,
+  moreutils,
   vscode-extension-update-script,
 }:
 let
@@ -24,6 +24,7 @@ let
     constructDrv = stdenv.mkDerivation;
     excludeDrvArgNames = [
       "vscodeExtUniqueId"
+      "defaultConfig"
     ];
     extendDrvArgs =
       finalAttrs:
@@ -34,6 +35,7 @@ let
         vscodeExtPublisher,
         vscodeExtName,
         vscodeExtUniqueId,
+        defaultConfig ? { },
         configurePhase ? ''
           runHook preConfigure
           runHook postConfigure
@@ -87,6 +89,33 @@ let
 
             runHook postInstall
           '';
+
+        postInstall =
+          let
+            jqExprs = lib.concatMapAttrsStringSep "| " (
+              defaultConfigKey: value:
+              let
+                value' = if lib.isAttrs value && value ? value then value.value else value;
+              in
+              # https://code.visualstudio.com/api/references/contribution-points
+              ''
+                .contributes."configuration.properties"."${defaultConfigKey}"${value.extraJqExpr or ""}.default = "${
+                  if lib.isDerivation value' then lib.getExe value' else value'
+                }"
+              ''
+            ) defaultConfig;
+            original = args.postInstall or "";
+          in
+          if defaultConfig == { } then
+            original
+          else
+            original
+            + ''
+              cd "$out/$installPrefix"
+              ${lib.getExe jq} -e '
+                ${jqExprs}' package.json |
+              ${lib.getExe' moreutils "sponge"} package.json
+            '';
       };
   };
 
@@ -98,6 +127,7 @@ let
     excludeDrvArgNames = [
       "mktplcRef"
       "vsix"
+      "defaultConfig"
     ];
     extendDrvArgs =
       finalAttrs:
@@ -106,6 +136,7 @@ let
         src ? null,
         vsix ? null,
         mktplcRef,
+        defaultConfig ? { },
         ...
       }:
       assert "" == name;
@@ -117,6 +148,7 @@ let
         vscodeExtPublisher = mktplcRef.publisher;
         vscodeExtName = mktplcRef.name;
         vscodeExtUniqueId = "${mktplcRef.publisher}.${mktplcRef.name}";
+        inherit defaultConfig;
       };
   };
 
