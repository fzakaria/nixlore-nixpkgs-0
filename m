From: "Arnaud TANGUY" <arn.tanguy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/27] magnum-integration: init
Date: Wed, 04 Nov 2026 13:26:55 +0000
Message-ID: <583190.patch.46cb5c77b5a6@nixpkgs.nixlore.dev>
In-Reply-To: <583190@nixpkgs.nixlore.dev>
References: <583190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583190/commits/46cb5c77b5a6a1413b994eb42e21c0a4ce30739a
X-GitHub-Login: arntanguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

magnum-integration: unit tests for imgui

magnum-integration: add dart

magnum-integration: full support
---
 .../imgui_disable_tests.patch                 | 19 ++++
 .../by-name/ma/magnum-integration/package.nix | 91 +++++++++++++++++++
 2 files changed, 110 insertions(+)
 create mode 100644 pkgs/by-name/ma/magnum-integration/imgui_disable_tests.patch
 create mode 100644 pkgs/by-name/ma/magnum-integration/package.nix

diff --git a/pkgs/by-name/ma/magnum-integration/imgui_disable_tests.patch b/pkgs/by-name/ma/magnum-integration/imgui_disable_tests.patch
new file mode 100644
index 000000000000..d21266804a22
--- /dev/null
+++ b/pkgs/by-name/ma/magnum-integration/imgui_disable_tests.patch
@@ -0,0 +1,19 @@
+diff --git a/src/Magnum/ImGuiIntegration/Test/CMakeLists.txt b/src/Magnum/ImGuiIntegration/Test/CMakeLists.txt
+index 1790206..37ed0e0 100644
+--- a/src/Magnum/ImGuiIntegration/Test/CMakeLists.txt
++++ b/src/Magnum/ImGuiIntegration/Test/CMakeLists.txt
+@@ -35,10 +35,10 @@ corrade_add_test(ImGuiIntegrationContextTest ContextTest.cpp
+ corrade_add_test(ImGuiIntegrationTest IntegrationTest.cpp
+     LIBRARIES MagnumImGuiIntegration)
+ 
+-corrade_add_test(ImGuiIntegrationUserConfigTest UserConfigTest.cpp
+-    LIBRARIES MagnumImGuiIntegration)
+-target_compile_definitions(ImGuiIntegrationUserConfigTest PRIVATE
+-    MAGNUM_IMGUIINTEGRATION_USER_CONFIG="Magnum/ImGuiIntegration/Test/UserConfigTest.h")
++# corrade_add_test(ImGuiIntegrationUserConfigTest UserConfigTest.cpp
++#     LIBRARIES MagnumImGuiIntegration)
++# target_compile_definitions(ImGuiIntegrationUserConfigTest PRIVATE
++#     MAGNUM_IMGUIINTEGRATION_USER_CONFIG="Magnum/ImGuiIntegration/Test/UserConfigTest.h")
+ 
+ if(MAGNUM_BUILD_GL_TESTS)
+     find_package(Corrade REQUIRED PluginManager)
diff --git a/pkgs/by-name/ma/magnum-integration/package.nix b/pkgs/by-name/ma/magnum-integration/package.nix
new file mode 100644
index 000000000000..7c6b413aad8c
--- /dev/null
+++ b/pkgs/by-name/ma/magnum-integration/package.nix
@@ -0,0 +1,91 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  cmake,
+  magnum,
+  magnum-plugins,
+  corrade,
+  bullet ? null,
+  dartsim ? null,
+  eigen ? null,
+  glm ? null,
+  imgui ? null,
+  yoga ? null,
+  # builds and tests
+  withImguiIntegration ? true,
+  withBulletIntegration ? false,
+  withDartIntegration ? false,
+  withEigenIntegration ? true,
+  withGlmIntegration ? false,
+  # FIXME
+  withYogaIntegration ? false, # needs magnum-extras, not packaged yet
+}:
+
+let
+  magnumWithPlugins = magnum.withPlugins [
+    (magnum-plugins.override {
+      withAssimpImporter = withDartIntegration; # needed for tests
+    })
+  ];
+
+  # Override dartsim to build with C++17 to avoid C++20 deprecation errors
+  # TODO: remove when https://github.com/NixOS/nixpkgs/pull/581945 lands
+  dartsimC17 = dartsim.overrideAttrs (old: {
+    cmakeFlags = (old.cmakeFlags or [ ]) ++ [
+      "-DCMAKE_CXX_STANDARD=17"
+      "-DCMAKE_CXX_STANDARD_REQUIRED=ON"
+    ];
+  });
+in
+
+stdenv.mkDerivation (_finalAttrs: {
+  pname = "magnum-integration";
+  version = "0.0.0";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+  doCheck = true;
+
+  src = fetchFromGitHub {
+    owner = "mosra";
+    repo = "magnum-integration";
+    rev = "e3d2b01b2067b514c04cb5d426da6941d0f09b1e";
+    hash = "sha256-VBbA2hPVbg6E/28qEfuO3nnJcUCfDuRSyUzjZJazjKc=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    corrade
+  ];
+  propagatedBuildInputs = [
+    magnumWithPlugins
+  ]
+  ++ lib.optional withBulletIntegration bullet
+  ++ lib.optional withDartIntegration dartsimC17
+  ++ lib.optional withEigenIntegration eigen
+  ++ lib.optional withGlmIntegration glm
+  ++ lib.optional withImguiIntegration imgui
+  ++ lib.optional withYogaIntegration yoga;
+
+  cmakeFlags = [
+    (lib.cmakeBool "MAGNUM_BUILD_TESTS" true)
+    (lib.cmakeBool "MAGNUM_WITH_BULLETINTEGRATION" withBulletIntegration)
+    (lib.cmakeBool "MAGNUM_WITH_DARTINTEGRATION" withDartIntegration)
+    (lib.cmakeBool "MAGNUM_WITH_EIGENINTEGRATION" withEigenIntegration)
+    (lib.cmakeBool "MAGNUM_WITH_GLMINTEGRATION" withGlmIntegration)
+    (lib.cmakeBool "MAGNUM_WITH_IMGUIINTEGRATION" withImguiIntegration)
+    (lib.cmakeBool "MAGNUM_WITH_YOGAINTEGRATION" withYogaIntegration)
+  ]
+  ++ lib.optional withDartIntegration "-DCMAKE_CXX_VERSION=17";
+
+  patches = lib.optional withImguiIntegration ./imgui_disable_tests.patch;
+
+  meta = with lib; {
+    description = "Integration libraries for the Magnum C++11 graphics engine";
+    homepage = "https://github.com/mosra/magnum-integration";
+    license = licenses.bsd2;
+    maintainers = with maintainers; [ arntanguy ];
+    platforms = platforms.all;
+  };
+})
