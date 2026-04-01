From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] qt6Packages.ktactilefeedback: init at 0-unstable-2025-07-25
Date: Wed, 01 Apr 2026 21:00:39 +0000
Message-ID: <505818.patch.e542067c766e@nixpkgs.nixlore.dev>
In-Reply-To: <505818@nixpkgs.nixlore.dev>
References: <505818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505818/commits/e542067c766e40676a4d772955c5e4544820278b
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/ktactilefeedback/default.nix    | 65 +++++++++++++++++++
 pkgs/top-level/qt6-packages.nix               |  2 +
 2 files changed, 67 insertions(+)
 create mode 100644 pkgs/development/libraries/ktactilefeedback/default.nix

diff --git a/pkgs/development/libraries/ktactilefeedback/default.nix b/pkgs/development/libraries/ktactilefeedback/default.nix
new file mode 100644
index 000000000000..2337b25b289b
--- /dev/null
+++ b/pkgs/development/libraries/ktactilefeedback/default.nix
@@ -0,0 +1,65 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitLab,
+  unstableGitUpdater,
+  cmake,
+  extra-cmake-modules,
+  qtbase,
+  qtdeclarative,
+  qtmultimedia,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "ktactilefeedback";
+  version = "0-unstable-2025-07-25";
+
+  src = fetchFromGitLab {
+    domain = "invent.kde.org";
+    owner = "jbbgameich";
+    repo = "ktactilefeedback";
+    rev = "da7858aaa125588d4c309f273afefff93222e8f9";
+    hash = "sha256-VEGZkA6bWuKJK6fk4u6RB5aMV8fbabD8ymm8HC/ddzg=";
+  };
+
+  outputs = [
+    "out"
+    "dev"
+  ];
+
+  nativeBuildInputs = [
+    cmake
+  ];
+
+  buildInputs = [
+    extra-cmake-modules
+    qtbase
+    qtmultimedia
+  ];
+
+  # Library
+  dontWrapQtApps = true;
+
+  cmakeFlags = [
+    # Need to run these post-install, so QML import path exists
+    (lib.cmakeBool "BUILD_TESTING" finalAttrs.finalPackage.doInstallCheck)
+  ];
+
+  doInstallCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
+  installCheckTarget = "test";
+  preInstallCheck = ''
+    export QML2_IMPORT_PATH=$out/${qtbase.qtQmlPrefix}:${lib.getBin qtdeclarative}/${qtbase.qtQmlPrefix}
+  '';
+
+  passthru.updateScript = unstableGitUpdater { };
+
+  meta = {
+    description = "Tactile feedback library for Qt";
+    homepage = "https://invent.kde.org/jbbgameich/ktactilefeedback";
+    license = lib.licenses.lgpl3Only;
+    maintainers = with lib.maintainers; [
+      OPNA2608
+    ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/top-level/qt6-packages.nix b/pkgs/top-level/qt6-packages.nix
index d424a7168b75..7481d36af040 100644
--- a/pkgs/top-level/qt6-packages.nix
+++ b/pkgs/top-level/qt6-packages.nix
@@ -67,6 +67,8 @@ makeScopeWithSplicing' {
       futuresql = callPackage ../development/libraries/futuresql { };
       kquickimageedit = callPackage ../development/libraries/kquickimageedit { };
 
+      ktactilefeedback = kdePackages.callPackage ../development/libraries/ktactilefeedback { };
+
       libiodata = callPackage ../development/libraries/libiodata { };
 
       libqaccessibilityclient = callPackage ../development/libraries/libqaccessibilityclient { };
