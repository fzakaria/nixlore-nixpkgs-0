From: "dmkhitaryan" <davtot111@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] qt-color-widgets: init at 2.2.0-unstable-2025-05-26
Date: Wed, 06 Aug 2025 00:32:33 +0000
Message-ID: <431307.patch.73da1baabeef@nixpkgs.nixlore.dev>
In-Reply-To: <431307@nixpkgs.nixlore.dev>
References: <431307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431307/commits/73da1baabeef77d1f9202d4ffe15aacb3e092e5b
X-GitHub-Login: dmkhitaryan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/qt-color-widgets/default.nix    | 40 +++++++++++++++++++
 pkgs/top-level/qt6-packages.nix               |  2 +
 2 files changed, 42 insertions(+)
 create mode 100644 pkgs/development/libraries/qt-color-widgets/default.nix

diff --git a/pkgs/development/libraries/qt-color-widgets/default.nix b/pkgs/development/libraries/qt-color-widgets/default.nix
new file mode 100644
index 000000000000..fc458b026ec6
--- /dev/null
+++ b/pkgs/development/libraries/qt-color-widgets/default.nix
@@ -0,0 +1,40 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitLab,
+  cmake,
+  qtbase,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "qt-color-widgets";
+  version = "2.2.0-unstable-2025-05-26";
+
+  src = fetchFromGitLab {
+    owner = "mattbas";
+    repo = "qt-color-widgets";
+    rev = "8491078434b24cba295b5e41cc0d2a94c7049a5b";
+    hash = "sha256-77G1NU7079pvqhQnSTmMdkd2g1R2hoJxn183WcsWq8c=";
+  };
+
+  dontWrapQtApps = true;
+
+  cmakeFlags = [
+    "-DQT_VERSION_MAJOR=${lib.versions.major qtbase.version}"
+  ];
+  nativeBuildInputs = [
+    cmake
+  ];
+
+  buildInputs = [
+    qtbase
+  ];
+
+  meta = {
+    homepage = "https://gitlab.com/mattbas/Qt-Color-Widgets";
+    description = "Qt (C++) widgets to manage color inputs";
+    license = lib.licenses.lgpl3Plus;
+    maintainers = with lib.maintainers; [ dmkhitaryan ];
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+  };
+})
diff --git a/pkgs/top-level/qt6-packages.nix b/pkgs/top-level/qt6-packages.nix
index 8a64dc00c9f9..536848b37661 100644
--- a/pkgs/top-level/qt6-packages.nix
+++ b/pkgs/top-level/qt6-packages.nix
@@ -95,6 +95,8 @@ makeScopeWithSplicing' {
 
       qt6gtk2 = callPackage ../tools/misc/qt6gtk2 { };
 
+      qt-color-widgets = callPackage ../development/libraries/qt-color-widgets { };
+
       qtforkawesome = callPackage ../development/libraries/qtforkawesome { };
 
       qtkeychain = callPackage ../development/libraries/qtkeychain { };
