From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/23] python3Packages.pinocchio: depend on pkgs.pinocchio
Date: Wed, 23 Jul 2025 18:20:30 +0000
Message-ID: <427827.patch.42d634267988@nixpkgs.nixlore.dev>
In-Reply-To: <427827@nixpkgs.nixlore.dev>
References: <427827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427827/commits/42d63426798833fee1c7c67dabdf54cc163dd371
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

instead of rebuild, use the new BUILD_STANDALONE_PYTHON_INTERFACE feature.
---
 pkgs/by-name/pi/pinocchio/package.nix         | 63 ++++++++-----------
 .../python-modules/pinocchio/default.nix      | 45 +++++++++++++
 pkgs/top-level/python-packages.nix            |  9 +--
 3 files changed, 72 insertions(+), 45 deletions(-)
 create mode 100644 pkgs/development/python-modules/pinocchio/default.nix

diff --git a/pkgs/by-name/pi/pinocchio/package.nix b/pkgs/by-name/pi/pinocchio/package.nix
index 366f17d77374..b04e7a25491a 100644
--- a/pkgs/by-name/pi/pinocchio/package.nix
+++ b/pkgs/by-name/pi/pinocchio/package.nix
@@ -5,6 +5,7 @@
   cmake,
   collisionSupport ? true,
   console-bridge,
+  ctestCheckHook,
   doxygen,
   eigen,
   example-robot-data,
@@ -13,8 +14,6 @@
   jrl-cmakemodules,
   lib,
   pkg-config,
-  pythonSupport ? false,
-  python3Packages,
   stdenv,
   urdfdom,
 }:
@@ -35,18 +34,7 @@ stdenv.mkDerivation (finalAttrs: {
     "doc"
   ];
 
-  # test failure, ref https://github.com/stack-of-tasks/pinocchio/issues/2277
-  prePatch = lib.optionalString (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64) ''
-    substituteInPlace unittest/algorithm/utils/CMakeLists.txt \
-      --replace-fail "add_pinocchio_unit_test(force)" ""
-  '';
-
   postPatch = ''
-    # example-robot-data models are used in checks.
-    # Upstream provide them as git submodule, but we can use our own version instead.
-    test -d models/example-robot-data && rmdir models/example-robot-data
-    ln -s ${example-robot-data.src} models/example-robot-data
-
     # allow package:// uri use in examples
     export ROS_PACKAGE_PATH=${example-robot-data}/share
 
@@ -60,47 +48,46 @@ stdenv.mkDerivation (finalAttrs: {
     cmake
     doxygen
     pkg-config
-  ]
-  ++ lib.optionals pythonSupport [
-    python3Packages.python
-    python3Packages.pythonImportsCheckHook
   ];
 
   propagatedBuildInputs = [
+    boost
+    coal
     console-bridge
+    eigen
     jrl-cmakemodules
     urdfdom
   ]
-  ++ lib.optionals (!pythonSupport) [
-    boost
-    eigen
-  ]
-  ++ lib.optionals (!pythonSupport && collisionSupport) [ coal ]
-  ++ lib.optionals pythonSupport [
-    python3Packages.boost
-    python3Packages.eigenpy
-  ]
-  ++ lib.optionals (pythonSupport && collisionSupport) [ python3Packages.coal ]
-  ++ lib.optionals (!pythonSupport && casadiSupport) [ casadi ]
-  ++ lib.optionals (pythonSupport && casadiSupport) [ python3Packages.casadi ];
+  ++ lib.optionals collisionSupport [ coal ]
+  ++ lib.optionals casadiSupport [ casadi ];
+
+  nativeCheckInputs = [
+    ctestCheckHook
+  ];
 
-  checkInputs = lib.optionals (pythonSupport && casadiSupport) [ python3Packages.matplotlib ];
+  checkInputs = [
+    example-robot-data
+  ];
+
+  disabledTests =
+    lib.optionals stdenv.hostPlatform.isDarwin [
+      # Disable test that fails on darwin
+      # https://github.com/stack-of-tasks/pinocchio/blob/42306ed023b301aafef91e2e76cb070c5e9c3f7d/flake.nix#L24C1-L27C17
+      "pinocchio-example-py-casadi-quadrotor-ocp"
+    ]
+    ++ lib.optionals (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64) [
+      # test failure, ref https://github.com/stack-of-tasks/pinocchio/issues/2277
+      "test-cpp-algorithm-utils-force"
+    ];
 
   cmakeFlags = [
-    (lib.cmakeBool "BUILD_PYTHON_INTERFACE" pythonSupport)
-    (lib.cmakeBool "BUILD_WITH_LIBPYTHON" pythonSupport)
+    (lib.cmakeBool "BUILD_PYTHON_INTERFACE" false)
     (lib.cmakeBool "BUILD_WITH_CASADI_SUPPORT" casadiSupport)
     (lib.cmakeBool "BUILD_WITH_COLLISION_SUPPORT" collisionSupport)
     (lib.cmakeBool "INSTALL_DOCUMENTATION" true)
-    # Disable test that fails on darwin
-    # https://github.com/stack-of-tasks/pinocchio/blob/42306ed023b301aafef91e2e76cb070c5e9c3f7d/flake.nix#L24C1-L27C17
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    (lib.cmakeFeature "CMAKE_CTEST_ARGUMENTS" "--exclude-regex;pinocchio-example-py-casadi-quadrotor-ocp")
   ];
 
   doCheck = true;
-  pythonImportsCheck = [ "pinocchio" ];
 
   meta = {
     description = "Fast and flexible implementation of Rigid Body Dynamics algorithms and their analytical derivatives";
diff --git a/pkgs/development/python-modules/pinocchio/default.nix b/pkgs/development/python-modules/pinocchio/default.nix
new file mode 100644
index 000000000000..d2f722d9ee5c
--- /dev/null
+++ b/pkgs/development/python-modules/pinocchio/default.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+
+  toPythonModule,
+  pythonImportsCheckHook,
+
+  pinocchio,
+
+  coal,
+  casadi,
+  matplotlib,
+  python,
+}:
+toPythonModule (
+  pinocchio.overrideAttrs (super: {
+    pname = "py-${super.pname}";
+
+    cmakeFlags = super.cmakeFlags ++ [
+      (lib.cmakeBool "BUILD_PYTHON_INTERFACE" true)
+      (lib.cmakeBool "BUILD_STANDALONE_PYTHON_INTERFACE" true)
+    ];
+
+    nativeBuildInputs = super.nativeBuildInputs ++ [
+      python
+    ];
+
+    propagatedBuildInputs = super.propagatedBuildInputs ++ [
+      casadi
+      coal
+      pinocchio
+    ];
+
+    checkInputs = super.checkInputs ++ [
+      matplotlib
+    ];
+
+    nativeCheckInputs = super.nativeCheckInputs ++ [
+      pythonImportsCheckHook
+    ];
+
+    pythonImportsCheck = [
+      "pinocchio"
+    ];
+  })
+)
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d2326c4fc879..3b72dfba853f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2774,7 +2774,7 @@ self: super: with self; {
 
   co2signal = callPackage ../development/python-modules/co2signal { };
 
-  coal = callPackage ../development/python-modules/coal { inherit (pkgs) coal;};
+  coal = callPackage ../development/python-modules/coal { inherit (pkgs) coal; };
 
   coapthon3 = callPackage ../development/python-modules/coapthon3 { };
 
@@ -11835,12 +11835,7 @@ self: super: with self; {
 
   ping3 = callPackage ../development/python-modules/ping3 { };
 
-  pinocchio = toPythonModule (
-    pkgs.pinocchio.override {
-      pythonSupport = true;
-      python3Packages = self;
-    }
-  );
+  pinocchio = callPackage ../development/python-modules/pinocchio { inherit (pkgs) pinocchio; };
 
   pins = callPackage ../development/python-modules/pins { };
 
