From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] firebird-emu: migrate to by-name
Date: Fri, 03 Apr 2026 13:17:46 +0000
Message-ID: <506305.patch.f1546d06900f@nixpkgs.nixlore.dev>
In-Reply-To: <506305@nixpkgs.nixlore.dev>
References: <506305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506305/commits/f1546d06900f5c3d1d74baa0e9cd112006373264
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../emulators/firebird-emu/default.nix        | 47 -------------------
 pkgs/by-name/fi/firebird-emu/package.nix      | 43 +++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 43 insertions(+), 49 deletions(-)
 delete mode 100644 pkgs/applications/emulators/firebird-emu/default.nix
 create mode 100644 pkgs/by-name/fi/firebird-emu/package.nix

diff --git a/pkgs/applications/emulators/firebird-emu/default.nix b/pkgs/applications/emulators/firebird-emu/default.nix
deleted file mode 100644
index 5ec7352d5774..000000000000
--- a/pkgs/applications/emulators/firebird-emu/default.nix
+++ /dev/null
@@ -1,47 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromGitHub,
-  qmake,
-  qtbase,
-  qtdeclarative,
-  qtquickcontrols,
-  wrapQtAppsHook,
-}:
-stdenv.mkDerivation (finalAttrs: {
-  pname = "firebird-emu";
-  version = "1.6";
-
-  src = fetchFromGitHub {
-    owner = "nspire-emus";
-    repo = "firebird";
-    rev = "v${finalAttrs.version}";
-    fetchSubmodules = true;
-    hash = "sha256-ZptjlnOiF+hKuKYvBFJL95H5YQuR99d4biOco/MVEmE=";
-  };
-
-  nativeBuildInputs = [
-    wrapQtAppsHook
-    qmake
-  ];
-
-  buildInputs = [
-    qtbase
-    qtdeclarative
-    qtquickcontrols
-  ];
-
-  postInstall = lib.optionalString stdenv.hostPlatform.isDarwin ''
-    mkdir $out/Applications
-    mv $out/bin/firebird-emu.app $out/Applications/
-  '';
-
-  meta = {
-    homepage = "https://github.com/nspire-emus/firebird";
-    changelog = "https://github.com/nspire-emus/firebird/releases/tag/v${finalAttrs.version}";
-    description = "Third-party multi-platform emulator of the ARM-based TI-Nspire™ calculators";
-    license = lib.licenses.gpl3;
-    maintainers = with lib.maintainers; [ pneumaticat ];
-    platforms = lib.platforms.unix;
-  };
-})
diff --git a/pkgs/by-name/fi/firebird-emu/package.nix b/pkgs/by-name/fi/firebird-emu/package.nix
new file mode 100644
index 000000000000..ce6fd7b7ebf9
--- /dev/null
+++ b/pkgs/by-name/fi/firebird-emu/package.nix
@@ -0,0 +1,43 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  qt5,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "firebird-emu";
+  version = "1.6";
+
+  src = fetchFromGitHub {
+    owner = "nspire-emus";
+    repo = "firebird";
+    rev = "v${finalAttrs.version}";
+    fetchSubmodules = true;
+    hash = "sha256-ZptjlnOiF+hKuKYvBFJL95H5YQuR99d4biOco/MVEmE=";
+  };
+
+  nativeBuildInputs = [
+    qt5.wrapQtAppsHook
+    qt5.qmake
+  ];
+
+  buildInputs = [
+    qt5.qtbase
+    qt5.qtdeclarative
+    qt5.qtquickcontrols
+  ];
+
+  postInstall = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    mkdir $out/Applications
+    mv $out/bin/firebird-emu.app $out/Applications/
+  '';
+
+  meta = {
+    homepage = "https://github.com/nspire-emus/firebird";
+    changelog = "https://github.com/nspire-emus/firebird/releases/tag/v${finalAttrs.version}";
+    description = "Third-party multi-platform emulator of the ARM-based TI-Nspire™ calculators";
+    license = lib.licenses.gpl3;
+    maintainers = with lib.maintainers; [ pneumaticat ];
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 30cc67350b58..d59d23cf70ea 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1249,8 +1249,6 @@ with pkgs;
   fceux-qt5 = fceux.override { ___qtVersion = "5"; };
   fceux-qt6 = fceux.override { ___qtVersion = "6"; };
 
-  firebird-emu = libsForQt5.callPackage ../applications/emulators/firebird-emu { };
-
   gcdemu = callPackage ../applications/emulators/cdemu/gui.nix { };
 
   goldberg-emu = callPackage ../applications/emulators/goldberg-emu {
