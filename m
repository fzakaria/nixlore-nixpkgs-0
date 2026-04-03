From: "Julien Moutinho" <julm@sourcephile.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] beamPackages.buildMix: compile non-deterministic deps in $out/src
Date: Fri, 03 Apr 2026 02:04:29 +0000
Message-ID: <506184.patch.1b113c39dc84@nixpkgs.nixlore.dev>
In-Reply-To: <506184@nixpkgs.nixlore.dev>
References: <506184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506184/commits/1b113c39dc84d882deb1bd0577cbadbe06a9c237
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`mix compile.surface` or `Fine.include_dir()`
use `module_info/1` to get source files of BEAM dependencies.

To work this requires:

1. `erlangDeterministicBuilds` set to `false`
   to preserve the build directory in `.beam` files.
2. to build dependencies in a directory persisting
   across nix builds: `$out/src` instead of `/build/source`.

Issue: https://github.com/surface-ui/surface/issues/762
---
 pkgs/development/beam-modules/build-mix.nix   | 10 ++++++++--
 pkgs/development/beam-modules/default.nix     |  1 +
 .../beam-copy-source-to-sourceRoot-hook.sh    | 19 +++++++++++++++++++
 .../beam-modules/hooks/default.nix            |  4 ++++
 4 files changed, 32 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/development/beam-modules/hooks/beam-copy-source-to-sourceRoot-hook.sh

diff --git a/pkgs/development/beam-modules/build-mix.nix b/pkgs/development/beam-modules/build-mix.nix
index 1994f89f3ef1..d73bb61756c8 100644
--- a/pkgs/development/beam-modules/build-mix.nix
+++ b/pkgs/development/beam-modules/build-mix.nix
@@ -3,6 +3,7 @@
   erlang,
   hex,
   beamCopySourceHook,
+  beamCopySourceToSourceRootHook,
   beamModuleInstallHook,
   mixBuildDirHook,
   mixCompileHook,
@@ -33,7 +34,12 @@ lib.extendMkDerivation {
       # Deterministic Erlang builds remove full system paths from debug information
       # among other things to keep builds more reproducible. See their docs for more:
       # https://www.erlang.org/doc/man/compile
-      erlangDeterministicBuilds ? true,
+      #
+      # Default to `true` to reduce the closure size
+      # and prevent `mix` to leave artifacts in `$out/src`
+      # but be aware that it breaks some apps (eg. those using Surface)
+      # see https://github.com/surface-ui/surface/issues/762#issuecomment-3577960256
+      erlangDeterministicBuilds ? finalAttrs.erlangDeterministicBuilds or true,
       ...
     }@args:
     {
@@ -74,7 +80,7 @@ lib.extendMkDerivation {
         elixir
         hex
 
-        beamCopySourceHook
+        (if erlangDeterministicBuilds then beamCopySourceHook else beamCopySourceToSourceRootHook)
         beamModuleInstallHook
         mixBuildDirHook
         mixCompileHook
diff --git a/pkgs/development/beam-modules/default.nix b/pkgs/development/beam-modules/default.nix
index 606a0af877d8..1686f6c5d9dc 100644
--- a/pkgs/development/beam-modules/default.nix
+++ b/pkgs/development/beam-modules/default.nix
@@ -92,6 +92,7 @@ let
 
       inherit (callPackages ./hooks { })
         beamCopySourceHook
+        beamCopySourceToSourceRootHook
         beamModuleInstallHook
         mixBuildDirHook
         mixCompileHook
diff --git a/pkgs/development/beam-modules/hooks/beam-copy-source-to-sourceRoot-hook.sh b/pkgs/development/beam-modules/hooks/beam-copy-source-to-sourceRoot-hook.sh
new file mode 100644
index 000000000000..c6f81fd4e9da
--- /dev/null
+++ b/pkgs/development/beam-modules/hooks/beam-copy-source-to-sourceRoot-hook.sh
@@ -0,0 +1,19 @@
+# When using some libraries (eg. surface or fine)
+# building needs to access files in the build path of dependencies
+# as returned by `module_info/1` (which requires `erlangDeterministicBuilds == false`).
+# Hence this hook makes the build happen inside `$out/src` instead of /build/source`.
+#
+# Remark: any `patchPhase` will (correctly) be applied to `$out/src`.
+#
+beamCopySourceToSourceRootHook() {
+  echo "Executing beamCopySourceToSourceRootHook"
+
+  mkdir -p "$out"
+  src="$out/src"
+  cp -r "$sourceRoot" "$src"
+  sourceRoot="$src"
+
+  echo "Finished beamCopySourceToSourceRootHook"
+}
+
+postUnpackHooks+=(beamCopySourceToSourceRootHook)
diff --git a/pkgs/development/beam-modules/hooks/default.nix b/pkgs/development/beam-modules/hooks/default.nix
index cb567537f628..6d06a382bf21 100644
--- a/pkgs/development/beam-modules/hooks/default.nix
+++ b/pkgs/development/beam-modules/hooks/default.nix
@@ -8,6 +8,10 @@
     meta.license = lib.licenses.mit;
   } ./beam-copy-source-hook.sh;
 
+  beamCopySourceToSourceRootHook = makeSetupHook {
+    name = "beam-copy-source-to-sourceRoot-hook.sh";
+  } ./beam-copy-source-to-sourceRoot-hook.sh;
+
   beamModuleInstallHook = makeSetupHook {
     name = "beam-module-install-hook.sh";
     meta.license = lib.licenses.mit;
