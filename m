From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/10] beamPackages.mixRelease: extract mixEscriptSetupHook
Date: Tue, 15 Sep 2026 04:38:59 +0000
Message-ID: <563431.patch.44323b5dcd21@nixpkgs.nixlore.dev>
In-Reply-To: <563431@nixpkgs.nixlore.dev>
References: <563431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563431/commits/44323b5dcd219511ea969b1d483afb0be9503c48
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-By: Claude Opus 5 (1M context) <noreply@anthropic.com>
---
 pkgs/development/beam-modules/default.nix     |  3 +-
 .../beam-modules/hooks/default.nix            | 11 ++++--
 .../hooks/mix-escript-setup-hook.sh           | 28 +++++++++++++++
 pkgs/development/beam-modules/mix-release.nix | 36 ++++++-------------
 4 files changed, 48 insertions(+), 30 deletions(-)
 create mode 100644 pkgs/development/beam-modules/hooks/mix-escript-setup-hook.sh

diff --git a/pkgs/development/beam-modules/default.nix b/pkgs/development/beam-modules/default.nix
index ac2536a46c92..675521d216d7 100644
--- a/pkgs/development/beam-modules/default.nix
+++ b/pkgs/development/beam-modules/default.nix
@@ -82,9 +82,10 @@ makeScopeWithSplicing' {
       inherit (pkgs.callPackages ./hooks { })
         beamCopySourceHook
         beamModuleInstallHook
+        mixAppConfigPatchHook
         mixBuildDirHook
         mixCompileHook
-        mixAppConfigPatchHook
+        mixEscriptSetupHook
         rebar3CompileHook
         rebarDevendorPatchHook
         ;
diff --git a/pkgs/development/beam-modules/hooks/default.nix b/pkgs/development/beam-modules/hooks/default.nix
index cb567537f628..4b87953ab1f4 100644
--- a/pkgs/development/beam-modules/hooks/default.nix
+++ b/pkgs/development/beam-modules/hooks/default.nix
@@ -13,6 +13,11 @@
     meta.license = lib.licenses.mit;
   } ./beam-module-install-hook.sh;
 
+  mixAppConfigPatchHook = makeSetupHook {
+    name = "mix-config-patch-hook.sh";
+    meta.license = lib.licenses.mit;
+  } ./mix-app-config-patch-hook.sh;
+
   mixBuildDirHook = makeSetupHook {
     name = "mix-configure-hook.sh";
     meta.license = lib.licenses.mit;
@@ -23,10 +28,10 @@
     meta.license = lib.licenses.mit;
   } ./mix-compile-hook.sh;
 
-  mixAppConfigPatchHook = makeSetupHook {
-    name = "mix-config-patch-hook.sh";
+  mixEscriptSetupHook = makeSetupHook {
+    name = "mix-escript-setup-hook.sh";
     meta.license = lib.licenses.mit;
-  } ./mix-app-config-patch-hook.sh;
+  } ./mix-escript-setup-hook.sh;
 
   rebar3CompileHook = makeSetupHook {
     name = "rebar3-compile-hook.sh";
diff --git a/pkgs/development/beam-modules/hooks/mix-escript-setup-hook.sh b/pkgs/development/beam-modules/hooks/mix-escript-setup-hook.sh
new file mode 100644
index 000000000000..87f93718ec97
--- /dev/null
+++ b/pkgs/development/beam-modules/hooks/mix-escript-setup-hook.sh
@@ -0,0 +1,28 @@
+# shellcheck shell=bash
+
+mixEscriptBuild() {
+  echo "Executing mixEscriptBuild"
+
+  mix escript.build --no-deps-check
+
+  echo "Finished mixEscriptBuild"
+}
+
+mixEscriptInstall() {
+  echo "Executing mixEscriptInstall"
+
+  runHook preInstall
+
+  mkdir -p "$out/bin"
+  cp "$escriptBinName" "$out/bin"
+
+  runHook postInstall
+
+  echo "Finished mixEscriptInstall"
+}
+
+postBuildHooks+=(mixEscriptBuild)
+
+if [ -z "${dontMixEscriptInstall-}" ] && [ -z "${installPhase-}" ]; then
+  installPhase=mixEscriptInstall
+fi
diff --git a/pkgs/development/beam-modules/mix-release.nix b/pkgs/development/beam-modules/mix-release.nix
index fcb383936249..60505f060993 100644
--- a/pkgs/development/beam-modules/mix-release.nix
+++ b/pkgs/development/beam-modules/mix-release.nix
@@ -17,6 +17,7 @@
   gnugrep,
   gawk,
   mixBuildDirHook,
+  mixEscriptSetupHook,
 }@inputs:
 
 lib.extendMkDerivation {
@@ -106,20 +107,17 @@ lib.extendMkDerivation {
             erlang
             elixir
             hex
+
+            bbe
+            findutils
             git
+            makeWrapper
+            ripgrep
+
             mixBuildDirHook
           ]
-        ++
-          # Mix deps
-          (builtins.attrValues mixNixDeps)
-        ++
-          # other compile-time deps
-          [
-            findutils
-            ripgrep
-            bbe
-            makeWrapper
-          ];
+        ++ lib.optionals (escriptBinName != null) [ mixEscriptSetupHook ]
+        ++ (builtins.attrValues mixNixDeps);
 
       buildInputs = [
         bashNonInteractive
@@ -216,10 +214,6 @@ lib.extendMkDerivation {
 
           mix compile --no-deps-check ${lib.concatStringsSep " " compileFlags}
 
-          ${lib.optionalString (escriptBinName != null) ''
-            mix escript.build --no-deps-check
-          ''}
-
           runHook postBuild
         '';
 
@@ -227,17 +221,7 @@ lib.extendMkDerivation {
         attrs.installPhase or ''
           runHook preInstall
 
-          ${
-            if (escriptBinName != null) then
-              ''
-                mkdir -p $out/bin
-                cp ${escriptBinName} $out/bin
-              ''
-            else
-              ''
-                mix release ${mixReleaseName} --no-deps-check --path "$out"
-              ''
-          }
+          mix release ${mixReleaseName} --no-deps-check --path "$out"
 
           runHook postInstall
         '';
