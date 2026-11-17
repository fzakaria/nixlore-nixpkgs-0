From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] antimicrox: modernize
Date: Tue, 17 Nov 2026 02:10:09 +0000
Message-ID: <589281.patch.215bcfbd354a@nixpkgs.nixlore.dev>
In-Reply-To: <589281@nixpkgs.nixlore.dev>
References: <589281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589281/commits/215bcfbd354a37236dd1cc2769d7c9dd36553154
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/antimicrox/package.nix | 75 ++++++++++++++++++--------
 1 file changed, 54 insertions(+), 21 deletions(-)

diff --git a/pkgs/by-name/an/antimicrox/package.nix b/pkgs/by-name/an/antimicrox/package.nix
index d0e6bf5105b5..ed2e310db149 100644
--- a/pkgs/by-name/an/antimicrox/package.nix
+++ b/pkgs/by-name/an/antimicrox/package.nix
@@ -1,56 +1,89 @@
 {
   lib,
   stdenv,
+  fetchFromGitHub,
+  SDL2,
   cmake,
-  kdePackages,
-  pkg-config,
+  gettext,
   itstool,
-  udevCheckHook,
-  SDL2,
-  libsForQt5,
+  kdePackages,
+  libx11,
+  libxi,
   libxtst,
-  fetchFromGitHub,
+  nix-update-script,
+  qt6,
+  udevCheckHook,
+  versionCheckHook,
+  writableTmpDirAsHomeHook,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "antimicrox";
   version = "3.6.2";
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   src = fetchFromGitHub {
     owner = "AntiMicroX";
     repo = "antimicrox";
-    rev = finalAttrs.version;
-    sha256 = "sha256-Hy0AHg3foZnIbN4Xx8kwYhbg+Z+cjdop6lYdgYPRyts=";
+    tag = finalAttrs.version;
+    hash = "sha256-Hy0AHg3foZnIbN4Xx8kwYhbg+Z+cjdop6lYdgYPRyts=";
   };
 
+  postPatch = ''
+    substituteInPlace CMakeLists.txt \
+      --replace-fail '"/usr/lib/udev/rules.d/"' "\"$out/lib/udev/rules.d/\""
+  '';
+
   nativeBuildInputs = [
     cmake
-    kdePackages.extra-cmake-modules
-    pkg-config
+    gettext
     itstool
-    udevCheckHook
-    libsForQt5.wrapQtAppsHook
+    qt6.qttools
+    qt6.wrapQtAppsHook
   ];
 
   buildInputs = [
-    SDL2
-    libsForQt5.qttools
+    kdePackages.extra-cmake-modules
+    libx11
+    libxi
     libxtst
+    qt6.qtbase
+    SDL2
   ];
 
-  postPatch = ''
-    substituteInPlace CMakeLists.txt \
-        --replace "/usr/lib/udev/rules.d/" "$out/lib/udev/rules.d/"
-  '';
+  cmakeFlags = [
+    (lib.cmakeBool "USE_QT6_BY_DEFAULT" true)
+    (lib.cmakeBool "CHECK_FOR_UPDATES" false)
+    (lib.cmakeFeature "ANTIMICROX_PKG_VERSION" finalAttrs.version)
+  ];
 
+  # upstream tests are Qt5-only and not built in CI
+  doCheck = false;
   doInstallCheck = true;
 
+  nativeInstallCheckInputs = [
+    udevCheckHook
+    versionCheckHook
+    writableTmpDirAsHomeHook
+  ];
+
+  preInstallCheck = ''
+    export QT_QPA_PLATFORM=offscreen
+  '';
+
+  versionCheckKeepEnvironment = "HOME QT_QPA_PLATFORM";
+
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "GUI for mapping keyboard and mouse controls to a gamepad";
-    inherit (finalAttrs.src.meta) homepage;
-    maintainers = [ ];
+    homepage = "https://github.com/AntiMicroX/antimicrox";
+    changelog = "https://github.com/AntiMicroX/antimicrox/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     license = lib.licenses.gpl3Plus;
-    platforms = with lib.platforms; linux;
+    maintainers = [ ];
+    platforms = lib.platforms.linux;
     mainProgram = "antimicrox";
   };
 })
