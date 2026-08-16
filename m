From: =?utf-8?q?Marco_K=C3=B6pcke?= <hello@capypara.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] jetbrains.pycharm{-oss}: migrate common overrides to hook
Date: Sun, 16 Aug 2026 13:50:16 +0000
Message-ID: <553326.patch.6bf57108320b@nixpkgs.nixlore.dev>
In-Reply-To: <553326@nixpkgs.nixlore.dev>
References: <553326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553326/commits/6bf57108320b814e92d52ff7b19369ae50b86b64
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Matt Sturgeon <matt@sturgeon.me.uk>
---
 .../editors/jetbrains/default.nix             | 29 ++++---------------
 .../hooks/cython-debug-speedups-hook.sh       | 12 ++++++++
 .../jetbrains/hooks/cython-debug-speedups.nix | 20 +++++++++++++
 .../editors/jetbrains/ides/pycharm-oss.nix    | 13 ++++++---
 .../editors/jetbrains/ides/pycharm.nix        | 13 ++++++---
 5 files changed, 55 insertions(+), 32 deletions(-)
 create mode 100644 pkgs/applications/editors/jetbrains/hooks/cython-debug-speedups-hook.sh
 create mode 100644 pkgs/applications/editors/jetbrains/hooks/cython-debug-speedups.nix

diff --git a/pkgs/applications/editors/jetbrains/default.nix b/pkgs/applications/editors/jetbrains/default.nix
index 3b76ea713b9b..7416e8d4898a 100644
--- a/pkgs/applications/editors/jetbrains/default.nix
+++ b/pkgs/applications/editors/jetbrains/default.nix
@@ -4,7 +4,6 @@
   stdenv,
   callPackage,
 
-  python3,
   jetbrains,
 
   vmopts ? null,
@@ -13,27 +12,6 @@
 let
   # Common build overrides, fixes, etc.
   # TODO: These should eventually be moved outside of this file
-  pyCharmCommonOverrides = (
-    finalAttrs: previousAttrs:
-    lib.optionalAttrs stdenv.hostPlatform.isLinux {
-      buildInputs =
-        with python3.pkgs;
-        (previousAttrs.buildInputs or [ ])
-        ++ [
-          python3
-          setuptools
-        ];
-      preInstall = ''
-        echo "compiling cython debug speedups"
-        if [[ -d plugins/python-ce ]]; then
-            ${python3.interpreter} plugins/python-ce/helpers/pydev/setup_cython.py build_ext --inplace
-        else
-            ${python3.interpreter} plugins/python/helpers/pydev/setup_cython.py build_ext --inplace
-        fi
-      '';
-      # See https://www.jetbrains.com/help/pycharm/2022.1/cython-speedups.html
-    }
-  );
   patchSharedLibs = lib.optionalString stdenv.hostPlatform.isLinux ''
     ls -d \
       $out/*/bin/*/linux/*/lib/liblldb.so \
@@ -56,6 +34,9 @@ in
   };
   mkJetBrainsSource = callPackage ./source/build.nix { };
 
+  # Hooks
+  cythonDebugSpeedupsHook = callPackage ./hooks/cython-debug-speedups.nix { };
+
   # Sorted alphabetically. Deprecated products and aliases are at the very end.
   clion = callPackage ./ides/clion.nix { inherit patchSharedLibs; };
   datagrip = callPackage ./ides/datagrip.nix { };
@@ -66,8 +47,8 @@ in
   idea-oss = callPackage ./ides/idea-oss.nix { };
   mps = callPackage ./ides/mps.nix { };
   phpstorm = callPackage ./ides/phpstorm.nix { };
-  pycharm = callPackage ./ides/pycharm.nix { inherit pyCharmCommonOverrides; };
-  pycharm-oss = callPackage ./ides/pycharm-oss.nix { inherit pyCharmCommonOverrides; };
+  pycharm = callPackage ./ides/pycharm.nix { };
+  pycharm-oss = callPackage ./ides/pycharm-oss.nix { };
   rider = callPackage ./ides/rider.nix { inherit patchSharedLibs; };
   ruby-mine = callPackage ./ides/ruby-mine.nix { };
   rust-rover = callPackage ./ides/rust-rover.nix { inherit patchSharedLibs; };
diff --git a/pkgs/applications/editors/jetbrains/hooks/cython-debug-speedups-hook.sh b/pkgs/applications/editors/jetbrains/hooks/cython-debug-speedups-hook.sh
new file mode 100644
index 000000000000..e6a6be836184
--- /dev/null
+++ b/pkgs/applications/editors/jetbrains/hooks/cython-debug-speedups-hook.sh
@@ -0,0 +1,12 @@
+#!@shell@
+
+compileCythonDebugSpeedupsHook() {
+    echo "compiling cython debug speedups" >&2
+    if [[ -d plugins/python-ce ]]; then
+        @python@ plugins/python-ce/helpers/pydev/setup_cython.py build_ext --inplace
+    else
+        @python@ plugins/python/helpers/pydev/setup_cython.py build_ext --inplace
+    fi
+}
+
+preInstallHooks+=(compileCythonDebugSpeedupsHook)
diff --git a/pkgs/applications/editors/jetbrains/hooks/cython-debug-speedups.nix b/pkgs/applications/editors/jetbrains/hooks/cython-debug-speedups.nix
new file mode 100644
index 000000000000..d0c274fea34d
--- /dev/null
+++ b/pkgs/applications/editors/jetbrains/hooks/cython-debug-speedups.nix
@@ -0,0 +1,20 @@
+{
+  bash,
+  lib,
+  makeSetupHook,
+  python3,
+}:
+/**
+  See https://www.jetbrains.com/help/pycharm/2026.2/cython-speedups.html
+*/
+makeSetupHook {
+  name = "cython-debug-speedups-hook";
+  substitutions = {
+    shell = lib.getExe bash;
+    python = python3.interpreter;
+  };
+  meta = {
+    description = "Setup hook that applies Cython-based debugger speedups from JetBrains";
+    teams = [ lib.teams.jetbrains ];
+  };
+} ./cython-debug-speedups-hook.sh
diff --git a/pkgs/applications/editors/jetbrains/ides/pycharm-oss.nix b/pkgs/applications/editors/jetbrains/ides/pycharm-oss.nix
index ab2589932e71..b22febebeb1e 100644
--- a/pkgs/applications/editors/jetbrains/ides/pycharm-oss.nix
+++ b/pkgs/applications/editors/jetbrains/ides/pycharm-oss.nix
@@ -3,7 +3,7 @@
   lib,
   jetbrains,
   stdenv,
-  pyCharmCommonOverrides,
+  python3,
 }:
 let
   src = jetbrains.mkJetBrainsSource {
@@ -35,7 +35,7 @@ let
     # update-script-end: source-args
   };
 in
-(jetbrains.mkJetBrainsProduct {
+jetbrains.mkJetBrainsProduct {
   inherit src fsnotifier;
   inherit (src)
     version
@@ -53,6 +53,12 @@ in
   product = "PyCharm Open Source";
   productShort = "PyCharm";
 
+  nativeBuildInputs = [
+    python3
+    python3.pkgs.setuptools
+    jetbrains.cythonDebugSpeedupsHook
+  ];
+
   # NOTE: meta attrs are used for the Linux desktop entries and may cause rebuilds when changed
   meta = {
     homepage = "https://www.jetbrains.com/pycharm/";
@@ -74,5 +80,4 @@ in
       ''
     ];
   };
-}).overrideAttrs
-  pyCharmCommonOverrides
+}
diff --git a/pkgs/applications/editors/jetbrains/ides/pycharm.nix b/pkgs/applications/editors/jetbrains/ides/pycharm.nix
index 9faa88611952..91558c70fe5b 100644
--- a/pkgs/applications/editors/jetbrains/ides/pycharm.nix
+++ b/pkgs/applications/editors/jetbrains/ides/pycharm.nix
@@ -5,8 +5,8 @@
   jetbrains,
   jetbrains-libdbm,
   fsnotifier,
-  pyCharmCommonOverrides,
   musl,
+  python3,
 }:
 let
   system = stdenv.hostPlatform.system;
@@ -27,7 +27,7 @@ let
   };
   # update-script-end: urls
 in
-(jetbrains.mkJetBrainsProduct {
+jetbrains.mkJetBrainsProduct {
   inherit jetbrains-libdbm fsnotifier;
 
   pname = "pycharm";
@@ -49,6 +49,12 @@ in
     else
       null;
 
+  nativeBuildInputs = [
+    python3
+    python3.pkgs.setuptools
+    jetbrains.cythonDebugSpeedupsHook
+  ];
+
   buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
     musl
   ];
@@ -72,5 +78,4 @@ in
       else
         [ lib.sourceTypes.binaryBytecode ];
   };
-}).overrideAttrs
-  pyCharmCommonOverrides
+}
