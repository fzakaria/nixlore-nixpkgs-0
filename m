From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.shiboken6-generator: add hook
Date: Tue, 25 Aug 2026 12:27:00 +0000
Message-ID: <556388.patch.590b5e324ea3@nixpkgs.nixlore.dev>
In-Reply-To: <556388@nixpkgs.nixlore.dev>
References: <556388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556388/commits/590b5e324ea304fbd24ced838f11e9d80df232ae
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../shiboken6-generator/default.nix            |  8 ++++++++
 .../shiboken6-generator/shiboken6-hook.sh      | 18 ++++++++++++++++++
 pkgs/kde/frameworks/kjobwidgets/default.nix    |  4 +---
 pkgs/kde/gear/akonadi-calendar/default.nix     |  6 +-----
 pkgs/kde/gear/akonadi/default.nix              |  6 ++----
 pkgs/kde/lib/mk-kde-derivation.nix             | 11 ++++++++---
 pkgs/kde/lib/move-outputs-hook.sh              | 12 +++++++++++-
 7 files changed, 49 insertions(+), 16 deletions(-)
 create mode 100644 pkgs/development/python-modules/shiboken6-generator/shiboken6-hook.sh

diff --git a/pkgs/development/python-modules/shiboken6-generator/default.nix b/pkgs/development/python-modules/shiboken6-generator/default.nix
index efb0e527ae14..b1aa8bea4d78 100644
--- a/pkgs/development/python-modules/shiboken6-generator/default.nix
+++ b/pkgs/development/python-modules/shiboken6-generator/default.nix
@@ -5,6 +5,7 @@
   python,
   cmake,
   stdenv,
+  makeShellWrapper,
 }:
 
 let
@@ -33,6 +34,7 @@ stdenv'.mkDerivation (finalAttrs: {
       ps.packaging
       ps.setuptools
     ]))
+    makeShellWrapper
   ];
 
   buildInputs = [
@@ -54,6 +56,12 @@ stdenv'.mkDerivation (finalAttrs: {
     cp -r shiboken6_generator.egg-info $out/${python.sitePackages}/
   '';
 
+  postFixup = ''
+    wrapProgramShell $out/bin/shiboken6 --add-flags '--typesystem-paths=$NIXPKGS_SHIBOKEN6_TYPESYSTEMS_PATH'
+  '';
+
+  setupHook = ./shiboken6-hook.sh;
+
   meta = {
     description = "Generator for the pyside6 Qt bindings - tools";
     license = with lib.licenses; [
diff --git a/pkgs/development/python-modules/shiboken6-generator/shiboken6-hook.sh b/pkgs/development/python-modules/shiboken6-generator/shiboken6-hook.sh
new file mode 100644
index 000000000000..07f2e7130fe8
--- /dev/null
+++ b/pkgs/development/python-modules/shiboken6-generator/shiboken6-hook.sh
@@ -0,0 +1,18 @@
+# shellcheck shell=bash
+# Variables we use here are set by the stdenv, no use complaining about them
+# shellcheck disable=SC2164
+
+shibokenEnvHook() {
+  if [ -d "$1/share/PySide6/typesystems" ]; then
+    addToSearchPath NIXPKGS_SHIBOKEN6_TYPESYSTEMS_PATH "$1/share/PySide6/typesystems"
+  fi
+  if [ -d "$1/include/PySide6" ]; then
+    for i in "$1/include/PySide6/"*; do
+      # horrible hack, see https://github.com/KDE/extra-cmake-modules/blob/bbbaae0dbbbea3a283ba45b00dd10fb0d7b631d9/modules/ECMGeneratePythonBindings.cmake#L84
+      if [ -d "$i" ]; then
+        export NIX_CFLAGS_COMPILE+=" -isystem $i"
+      fi
+    done
+  fi
+}
+addEnvHooks "$targetOffset" shibokenEnvHook
diff --git a/pkgs/kde/frameworks/kjobwidgets/default.nix b/pkgs/kde/frameworks/kjobwidgets/default.nix
index 4fd488aa5ad8..db4273573577 100644
--- a/pkgs/kde/frameworks/kjobwidgets/default.nix
+++ b/pkgs/kde/frameworks/kjobwidgets/default.nix
@@ -7,7 +7,5 @@ mkKdeDerivation {
 
   extraNativeBuildInputs = [ qttools ];
 
-  # FIXME: depends on kcoreaddons typesystem info, we need
-  # a Shiboken wrapper to propagate this properly.
-  extraCmakeFlags = [ "-DBUILD_PYTHON_BINDINGS=OFF" ];
+  hasPythonBindings = true;
 }
diff --git a/pkgs/kde/gear/akonadi-calendar/default.nix b/pkgs/kde/gear/akonadi-calendar/default.nix
index 736352aec43c..2ff2f3c6c83d 100644
--- a/pkgs/kde/gear/akonadi-calendar/default.nix
+++ b/pkgs/kde/gear/akonadi-calendar/default.nix
@@ -2,11 +2,7 @@
 mkKdeDerivation {
   pname = "akonadi-calendar";
 
-  extraCmakeFlags = [
-    # FIXME: depends on kcoreaddons typesystem info, we need
-    # a Shiboken wrapper to propagate this properly.
-    "-DBUILD_PYTHON_BINDINGS=OFF"
-  ];
+  hasPythonBindings = true;
 
   meta.mainProgram = "kalendarac";
 }
diff --git a/pkgs/kde/gear/akonadi/default.nix b/pkgs/kde/gear/akonadi/default.nix
index 717a63754f9d..b05e412756f9 100644
--- a/pkgs/kde/gear/akonadi/default.nix
+++ b/pkgs/kde/gear/akonadi/default.nix
@@ -28,9 +28,6 @@ mkKdeDerivation {
 
   extraCmakeFlags = [
     "-DDATABASE_BACKEND=${lib.toUpper backend}"
-    # FIXME: depends on kcoreaddons typesystem info, we need
-    # a Shiboken wrapper to propagate this properly.
-    "-DBUILD_PYTHON_BINDINGS=OFF"
   ]
   ++ lib.optionals (backend == "mysql") [
     "-DMYSQLD_SCRIPTS_PATH=${lib.getBin mariadb}/bin"
@@ -39,6 +36,8 @@ mkKdeDerivation {
     "-DPOSTGRES_PATH=${lib.getBin libpq}/bin"
   ];
 
+  hasPythonBindings = true;
+
   extraNativeBuildInputs = [
     qttools
     shared-mime-info
@@ -54,7 +53,6 @@ mkKdeDerivation {
   ++ lib.optionals (backend == "sqlite") [ sqlite ];
 
   # Hardcoded as a QString, which is UTF-16 so Nix can't pick it up automatically
-
   postFixup = ''
     mkdir -p $out/nix-support
   ''
diff --git a/pkgs/kde/lib/mk-kde-derivation.nix b/pkgs/kde/lib/mk-kde-derivation.nix
index 35ce81fe0b6e..20ccc149995d 100644
--- a/pkgs/kde/lib/mk-kde-derivation.nix
+++ b/pkgs/kde/lib/mk-kde-derivation.nix
@@ -78,6 +78,7 @@ let
   # FIXME(later): this is wrong for cross, some of these things really need to go into nativeBuildInputs,
   # but cross is currently very broken anyway, so we can figure this out later.
   deps = map (dep: self.${dep}) filteredDepNames;
+  pyDeps = builtins.concatMap (dep: if dep ? python then [ dep.python ] else [ ]) deps;
 
   traceDuplicateDeps =
     attrName: attrValue:
@@ -127,9 +128,13 @@ let
     buildInputs = [
       qt6.qtbase
     ]
-    ++ lib.optionals hasPythonBindings [
-      python3Packages.pyside6
-    ]
+    ++ lib.optionals hasPythonBindings (
+      [
+        python3Packages.pyside6
+      ]
+      # pyDeps manually propagated in moveOutputsHook
+      ++ pyDeps
+    )
     ++ extraBuildInputs;
 
     # FIXME: figure out what to propagate here
diff --git a/pkgs/kde/lib/move-outputs-hook.sh b/pkgs/kde/lib/move-outputs-hook.sh
index 322241da1406..e61edc291cb7 100644
--- a/pkgs/kde/lib/move-outputs-hook.sh
+++ b/pkgs/kde/lib/move-outputs-hook.sh
@@ -1,6 +1,15 @@
 # shellcheck shell=bash
 # shellcheck disable=SC2154
 
+declare -a NIXPKGS_KDE_PYTHON_DEPS
+
+findKDEPythonDepsHook() {
+  if [ -d "$1/share/PySide6/typesystems" ]; then
+    NIXPKGS_KDE_PYTHON_DEPS+=("$1")
+  fi
+}
+addEnvHooks "$targetOffset" findKDEPythonDepsHook
+
 moveKF6Outputs() {
     if [ -n "$devtools" ]; then
         mkdir -p "$devtools"
@@ -8,10 +17,11 @@ moveKF6Outputs() {
     fi
 
     if [ -n "$python" ]; then
-        mkdir -p "$python"
+        mkdir -p "$python/nix-support"
         moveToOutput 'lib/python*' "$python"
         moveToOutput 'share/PySide6' "$python"
         moveToOutput 'include/PySide6' "$python"
+        echo "${NIXPKGS_KDE_PYTHON_DEPS[@]}" > "$python/nix-support/propagated-build-inputs"
     fi
 }
 
