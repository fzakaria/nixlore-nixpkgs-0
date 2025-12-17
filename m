From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 075/100] python3Packages.setuptools-rust: fix python version inconsistency
Date: Wed, 17 Dec 2025 08:35:50 +0000
Message-ID: <471587.patch.956686248551@nixpkgs.nixlore.dev>
In-Reply-To: <471587@nixpkgs.nixlore.dev>
References: <471587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471587/commits/956686248551ea0f1e40495e4e642d8c8e46dfe1
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../setuptools-rust/default.nix               | 21 +++++++------------
 1 file changed, 7 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/python-modules/setuptools-rust/default.nix b/pkgs/development/python-modules/setuptools-rust/default.nix
index cb4984d2852c..0ccf20709c5d 100644
--- a/pkgs/development/python-modules/setuptools-rust/default.nix
+++ b/pkgs/development/python-modules/setuptools-rust/default.nix
@@ -13,6 +13,7 @@
   setuptools-rust,
   setuptools-scm,
   replaceVars,
+  python,
   targetPackages,
 }:
 buildPythonPackage rec {
@@ -44,20 +45,12 @@ buildPythonPackage rec {
 
   # integrate the setup hook to set up the build environment for cross compilation
   # this hook is automatically propagated to consumers using setuptools-rust as build-system
-  #
-  # Only include the setup hook if targetPackages.python3 is defined.
-  # targetPackages.python3 is not always available, for example when including
-  # setuptools-rust via buildInputs instead of nativeBuildInputs or building it directly.
-  setupHook =
-    if !(targetPackages ? python3) then
-      null
-    else
-      replaceVars ./setuptools-rust-hook.sh {
-        pyLibDir = "${targetPackages.python3}/lib/${targetPackages.python3.libPrefix}";
-        cargoBuildTarget = stdenv.targetPlatform.rust.rustcTargetSpec;
-        cargoLinkerVar = stdenv.targetPlatform.rust.cargoEnvVarTarget;
-        targetLinker = "${targetPackages.stdenv.cc}/bin/${targetPackages.stdenv.cc.targetPrefix}cc";
-      };
+  setupHook = replaceVars ./setuptools-rust-hook.sh {
+    pyLibDir = "${python.pythonOnTargetForTarget}/lib/${python.pythonOnTargetForTarget.libPrefix}";
+    cargoBuildTarget = stdenv.targetPlatform.rust.rustcTargetSpec;
+    cargoLinkerVar = stdenv.targetPlatform.rust.cargoEnvVarTarget;
+    targetLinker = "${targetPackages.stdenv.cc}/bin/${targetPackages.stdenv.cc.targetPrefix}cc";
+  };
 
   passthru.tests = {
     pyo3 = maturin.tests.pyo3.override {
