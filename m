From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] beamPackages.mixRelease: extract mixNixDepsSetupHook
Date: Tue, 15 Sep 2026 04:39:03 +0000
Message-ID: <563431.patch.16f22d759935@nixpkgs.nixlore.dev>
In-Reply-To: <563431@nixpkgs.nixlore.dev>
References: <563431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563431/commits/16f22d7599350f442b6e1729b3b71b3650597485
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/beam-modules/default.nix     |  1 +
 .../beam-modules/hooks/default.nix            |  5 +++++
 .../hooks/mix-nix-deps-setup-hook.sh          | 21 +++++++++++++++++++
 pkgs/development/beam-modules/mix-release.nix | 20 +++---------------
 4 files changed, 30 insertions(+), 17 deletions(-)
 create mode 100755 pkgs/development/beam-modules/hooks/mix-nix-deps-setup-hook.sh

diff --git a/pkgs/development/beam-modules/default.nix b/pkgs/development/beam-modules/default.nix
index c4dbcf310d9f..8e0db062e3d7 100644
--- a/pkgs/development/beam-modules/default.nix
+++ b/pkgs/development/beam-modules/default.nix
@@ -87,6 +87,7 @@ makeScopeWithSplicing' {
         mixCompileHook
         mixEscriptSetupHook
         mixFodDepsSetupHook
+        mixNixDepsSetupHook
         mixReleaseSetupHook
         rebar3CompileHook
         rebarDevendorPatchHook
diff --git a/pkgs/development/beam-modules/hooks/default.nix b/pkgs/development/beam-modules/hooks/default.nix
index 42d24aaac61d..335a181ebba7 100644
--- a/pkgs/development/beam-modules/hooks/default.nix
+++ b/pkgs/development/beam-modules/hooks/default.nix
@@ -38,6 +38,11 @@
     meta.license = lib.licenses.mit;
   } ./mix-fod-deps-setup-hook.sh;
 
+  mixNixDepsSetupHook = makeSetupHook {
+    name = "mix-nix-deps-setup-hook";
+    meta.license = lib.licenses.mit;
+  } ./mix-nix-deps-setup-hook.sh;
+
   mixReleaseSetupHook = makeSetupHook {
     name = "mix-release-setup-hook.sh";
     meta.license = lib.licenses.mit;
diff --git a/pkgs/development/beam-modules/hooks/mix-nix-deps-setup-hook.sh b/pkgs/development/beam-modules/hooks/mix-nix-deps-setup-hook.sh
new file mode 100755
index 000000000000..18edca00e514
--- /dev/null
+++ b/pkgs/development/beam-modules/hooks/mix-nix-deps-setup-hook.sh
@@ -0,0 +1,21 @@
+# shellcheck shell=bash
+#
+# Symlink dependency sources. This is needed for projects that require
+# access to the source of their dependencies. For example, Phoenix
+# projects need javascript assets to build asset bundles.
+
+mixNixDepsPostConfigure() {
+  echo "Executing mixNixDepsPostConfigure"
+
+  local name
+  for name in "${!mixNixDeps[@]}"; do
+    if [ -d "${mixNixDeps[$name]}/src" ]; then
+      mkdir -p deps
+      ln -sv "${mixNixDeps[$name]}/src" "deps/$name"
+    fi
+  done
+
+  echo "Finished mixNixDepsPostConfigure"
+}
+
+postConfigureHooks+=(mixNixDepsPostConfigure)
diff --git a/pkgs/development/beam-modules/mix-release.nix b/pkgs/development/beam-modules/mix-release.nix
index 93bd199bee1c..1d14209fd469 100644
--- a/pkgs/development/beam-modules/mix-release.nix
+++ b/pkgs/development/beam-modules/mix-release.nix
@@ -21,6 +21,7 @@
   mixCompileHook,
   mixEscriptSetupHook,
   mixFodDepsSetupHook,
+  mixNixDepsSetupHook,
   mixReleaseSetupHook,
 }@inputs:
 
@@ -30,7 +31,6 @@ lib.extendMkDerivation {
   excludeDrvArgNames = [
     "compileFlags"
     "erlangCompilerOptions"
-    "mixNixDeps"
   ];
 
   extendDrvArgs =
@@ -125,8 +125,8 @@ lib.extendMkDerivation {
           ]
         ++ lib.optionals (escriptBinName != null) [ mixEscriptSetupHook ]
         ++ lib.optionals (escriptBinName == null) [ mixReleaseSetupHook ]
-        ++ (builtins.attrValues mixNixDeps)
-        ++ lib.optionals (mixFodDeps != null) [ mixFodDepsSetupHook ];
+        ++ lib.optionals (mixFodDeps != null) [ mixFodDepsSetupHook ]
+        ++ lib.optionals (mixNixDeps != { }) ([ mixNixDepsSetupHook ] ++ (builtins.attrValues mixNixDeps));
 
       buildInputs = [
         bashNonInteractive
@@ -176,20 +176,6 @@ lib.extendMkDerivation {
           # Phoenix projects for example will need compile.phoenix.
           mix deps.compile --no-deps-check --skip-umbrella-children
 
-          # Symlink dependency sources. This is needed for projects that require
-          # access to the source of their dependencies. For example, Phoenix
-          # projects need javascript assets to build asset bundles.
-          ${lib.optionalString (mixNixDeps != { }) ''
-            mkdir -p deps
-
-            ${lib.concatMapAttrsStringSep "\n" (name: dep: ''
-              dep_path="deps/${name}"
-              if [ -d "${dep}/src" ]; then
-                ln -sv ${dep}/src $dep_path
-              fi
-            '') mixNixDeps}
-          ''}
-
           runHook postConfigure
         '';
 
