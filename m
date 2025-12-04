From: "DavHau" <hsngrmpf+github@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.setuptools-rust: fix cross build for all `setuptools-rust` based packages
Date: Thu, 04 Dec 2025 12:33:18 +0000
Message-ID: <467817.patch.e65630386777@nixpkgs.nixlore.dev>
In-Reply-To: <467817@nixpkgs.nixlore.dev>
References: <467817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467817/commits/e65630386777c3f21977611f7b802aeae30b6f2c
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Prior to this change all python packages using `setuptools-rust` were broken when cross compiled as they built binaries for the build platform instead of for the host platform.

The setuptoolsRustBuildHook hook would have to be included as a native build input instead of the `setuptools-rust` package, but practically wasn't used anywhere.

This change makes it so that `setuptoolsRustBuildHook` becomes unnecessary, and instead `setuptools-rust` propagates a setup-hook directly setting up the build environment, similar to how cmake does it when included via nativeBuildInputs.

This change fixes cross on all packages using `setuptools-rust` as a build-system.
---
 .../ceph/old-python-packages/cryptography.nix |  7 +++++--
 .../interpreters/python/hooks/default.nix     | 14 -------------
 .../python/hooks/setuptools-rust-hook.sh      | 20 ------------------
 .../setuptools-rust/default.nix               | 21 ++++++++++++++++++-
 .../setuptools-rust/setuptools-rust-hook.sh   | 20 ++++++++++++++++++
 pkgs/top-level/python-aliases.nix             |  1 +
 6 files changed, 46 insertions(+), 37 deletions(-)
 delete mode 100644 pkgs/development/interpreters/python/hooks/setuptools-rust-hook.sh
 create mode 100644 pkgs/development/python-modules/setuptools-rust/setuptools-rust-hook.sh

diff --git a/pkgs/by-name/ce/ceph/old-python-packages/cryptography.nix b/pkgs/by-name/ce/ceph/old-python-packages/cryptography.nix
index f10d285617a7..f6129b7c0554 100644
--- a/pkgs/by-name/ce/ceph/old-python-packages/cryptography.nix
+++ b/pkgs/by-name/ce/ceph/old-python-packages/cryptography.nix
@@ -9,7 +9,7 @@
   rustPlatform,
   cargo,
   rustc,
-  setuptoolsRustBuildHook,
+  setuptools-rust,
   openssl,
   Security ? null,
   isPyPy,
@@ -74,9 +74,12 @@ buildPythonPackage rec {
 
   cargoRoot = "src/rust";
 
+  build-system = [
+    setuptools-rust
+  ];
+
   nativeBuildInputs = [
     rustPlatform.cargoSetupHook
-    setuptoolsRustBuildHook
     cargo
     rustc
     pkg-config
diff --git a/pkgs/development/interpreters/python/hooks/default.nix b/pkgs/development/interpreters/python/hooks/default.nix
index b3c97de30317..602030cae5e3 100644
--- a/pkgs/development/interpreters/python/hooks/default.nix
+++ b/pkgs/development/interpreters/python/hooks/default.nix
@@ -441,20 +441,6 @@ in
     } ./setuptools-build-hook.sh
   ) { };
 
-  setuptoolsRustBuildHook = callPackage (
-    { makePythonHook, setuptools-rust }:
-    makePythonHook {
-      name = "setuptools-rust-setup-hook";
-      propagatedBuildInputs = [ setuptools-rust ];
-      substitutions = {
-        pyLibDir = "${python}/lib/${python.libPrefix}";
-        cargoBuildTarget = stdenv.hostPlatform.rust.rustcTargetSpec;
-        cargoLinkerVar = stdenv.hostPlatform.rust.cargoEnvVarTarget;
-        targetLinker = "${stdenv.cc}/bin/${stdenv.cc.targetPrefix}cc";
-      };
-    } ./setuptools-rust-hook.sh
-  ) { };
-
   unittestCheckHook = callPackage (
     { makePythonHook }:
     makePythonHook {
diff --git a/pkgs/development/interpreters/python/hooks/setuptools-rust-hook.sh b/pkgs/development/interpreters/python/hooks/setuptools-rust-hook.sh
deleted file mode 100644
index 5a0916f8acc4..000000000000
--- a/pkgs/development/interpreters/python/hooks/setuptools-rust-hook.sh
+++ /dev/null
@@ -1,20 +0,0 @@
-# shellcheck shell=bash
-
-echo "Sourcing setuptools-rust-hook"
-
-setuptoolsRustSetup() {
-    # This can work only if rustPlatform.cargoSetupHook is also included
-    if ! command -v cargoSetupPostPatchHook >/dev/null; then
-        echo "ERROR: setuptools-rust has to be used alongside with rustPlatform.cargoSetupHook!"
-        exit 1
-    fi
-
-    export PYO3_CROSS_LIB_DIR="@pyLibDir@"
-    export CARGO_BUILD_TARGET=@cargoBuildTarget@
-    # TODO theoretically setting linker should not be required because it is
-    # already set in pkgs/build-support/rust/hooks/default.nix but build fails
-    # on missing linker without this.
-    export CARGO_TARGET_@cargoLinkerVar@_LINKER=@targetLinker@
-}
-
-preConfigureHooks+=(setuptoolsRustSetup)
diff --git a/pkgs/development/python-modules/setuptools-rust/default.nix b/pkgs/development/python-modules/setuptools-rust/default.nix
index 087e5026c33b..3e7dd96253f0 100644
--- a/pkgs/development/python-modules/setuptools-rust/default.nix
+++ b/pkgs/development/python-modules/setuptools-rust/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   buildPythonPackage,
   fetchPypi,
   maturin,
@@ -11,8 +12,9 @@
   setuptools,
   setuptools-rust,
   setuptools-scm,
+  replaceVars,
+  targetPackages,
 }:
-
 buildPythonPackage rec {
   pname = "setuptools-rust";
   version = "1.12.0";
@@ -40,6 +42,23 @@ buildPythonPackage rec {
 
   doCheck = false;
 
+  # integrate the setup hook to set up the build environment for cross compilation
+  # this hook is automatically propagated to consumers using setuptools-rust as build-system
+  #
+  # Only include the setup hook if targetPackages.python3 is defined.
+  # targetPackages.python3 is not always available, for example when including
+  # setuptools-rust via buildInputs instead of nativeBuildInputs or building it directly.
+  setupHook =
+    if !(targetPackages ? python3) then
+      null
+    else
+      replaceVars ./setuptools-rust-hook.sh {
+        pyLibDir = "${targetPackages.python3}/lib/${targetPackages.python3.libPrefix}";
+        cargoBuildTarget = stdenv.targetPlatform.rust.rustcTargetSpec;
+        cargoLinkerVar = stdenv.targetPlatform.rust.cargoEnvVarTarget;
+        targetLinker = "${targetPackages.stdenv.cc}/bin/${targetPackages.stdenv.cc.targetPrefix}cc";
+      };
+
   passthru.tests = {
     pyo3 = maturin.tests.pyo3.override {
       format = "setuptools";
diff --git a/pkgs/development/python-modules/setuptools-rust/setuptools-rust-hook.sh b/pkgs/development/python-modules/setuptools-rust/setuptools-rust-hook.sh
new file mode 100644
index 000000000000..5a0916f8acc4
--- /dev/null
+++ b/pkgs/development/python-modules/setuptools-rust/setuptools-rust-hook.sh
@@ -0,0 +1,20 @@
+# shellcheck shell=bash
+
+echo "Sourcing setuptools-rust-hook"
+
+setuptoolsRustSetup() {
+    # This can work only if rustPlatform.cargoSetupHook is also included
+    if ! command -v cargoSetupPostPatchHook >/dev/null; then
+        echo "ERROR: setuptools-rust has to be used alongside with rustPlatform.cargoSetupHook!"
+        exit 1
+    fi
+
+    export PYO3_CROSS_LIB_DIR="@pyLibDir@"
+    export CARGO_BUILD_TARGET=@cargoBuildTarget@
+    # TODO theoretically setting linker should not be required because it is
+    # already set in pkgs/build-support/rust/hooks/default.nix but build fails
+    # on missing linker without this.
+    export CARGO_TARGET_@cargoLinkerVar@_LINKER=@targetLinker@
+}
+
+preConfigureHooks+=(setuptoolsRustSetup)
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 321d01c9ba12..c0afe1d97df4 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -437,6 +437,7 @@ mapAliases {
   sentry-sdk_2 = throw "'sentry-sdk_2' has been renamed to/replaced by 'sentry-sdk'"; # Converted to throw 2025-10-29
   setuptools_dso = throw "'setuptools_dso' has been renamed to/replaced by 'setuptools-dso'"; # Converted to throw 2025-10-29
   setuptools_scm = throw "'setuptools_scm' has been renamed to/replaced by 'setuptools-scm'"; # Converted to throw 2025-10-29
+  setuptoolsRustBuildHook = lib.warn "setuptoolsRustBuildHook is deprecated. Instead, include 'setuptools-rust' via 'build-system'" setuptools-rust; # added 2025-12-07
   setuptoolsTrial = throw "'setuptoolsTrial' has been renamed to/replaced by 'setuptools-trial'"; # Converted to throw 2025-10-29
   sharkiqpy = throw "'sharkiqpy' has been renamed to/replaced by 'sharkiq'"; # Converted to throw 2025-10-29
   shippai = throw "shippai has been removed because the upstream repository was archived in 2023"; # added 2025-07-09
