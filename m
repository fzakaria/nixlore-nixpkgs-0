From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/23] focuswriter: move to by-name
Date: Sat, 03 Jan 2026 01:42:03 +0000
Message-ID: <476463.patch.de5e0a74e1f0@nixpkgs.nixlore.dev>
In-Reply-To: <476463@nixpkgs.nixlore.dev>
References: <476463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476463/commits/de5e0a74e1f0c3258c4c4e05951c3e17dcebdae0
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/focuswriter/default.nix           | 55 -------------------
 pkgs/by-name/fo/focuswriter/package.nix       | 49 +++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 49 insertions(+), 57 deletions(-)
 delete mode 100644 pkgs/applications/editors/focuswriter/default.nix
 create mode 100644 pkgs/by-name/fo/focuswriter/package.nix

diff --git a/pkgs/applications/editors/focuswriter/default.nix b/pkgs/applications/editors/focuswriter/default.nix
deleted file mode 100644
index 0bc8aa027561..000000000000
--- a/pkgs/applications/editors/focuswriter/default.nix
+++ /dev/null
@@ -1,55 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  fetchpatch,
-  pkg-config,
-  cmake,
-  hunspell,
-  qtbase,
-  qtmultimedia,
-  qttools,
-  qt5compat,
-  qtwayland,
-  wrapQtAppsHook,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "focuswriter";
-  version = "1.8.13";
-
-  src = fetchFromGitHub {
-    owner = "gottcode";
-    repo = "focuswriter";
-    rev = "v${version}";
-    hash = "sha256-lKhgfFPEcipQcW1S2+ntglVacH6dEcGpnNHvwgeVIzI=";
-  };
-
-  nativeBuildInputs = [
-    pkg-config
-    cmake
-    qttools
-    wrapQtAppsHook
-  ];
-  buildInputs = [
-    hunspell
-    qtbase
-    qtmultimedia
-    qt5compat
-    qtwayland
-  ];
-
-  installFlags = [ "INSTALL_ROOT=$(out)" ];
-
-  meta = {
-    description = "Simple, distraction-free writing environment";
-    license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [
-      madjar
-      kashw2
-    ];
-    platforms = lib.platforms.linux;
-    homepage = "https://gottcode.org/focuswriter/";
-    mainProgram = "focuswriter";
-  };
-}
diff --git a/pkgs/by-name/fo/focuswriter/package.nix b/pkgs/by-name/fo/focuswriter/package.nix
new file mode 100644
index 000000000000..e1eab242465b
--- /dev/null
+++ b/pkgs/by-name/fo/focuswriter/package.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  pkg-config,
+  cmake,
+  hunspell,
+  qt6,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "focuswriter";
+  version = "1.8.13";
+
+  src = fetchFromGitHub {
+    owner = "gottcode";
+    repo = "focuswriter";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-lKhgfFPEcipQcW1S2+ntglVacH6dEcGpnNHvwgeVIzI=";
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+    cmake
+    qt6.qttools
+    qt6.wrapQtAppsHook
+  ];
+  buildInputs = [
+    hunspell
+    qt6.qtbase
+    qt6.qtmultimedia
+    qt6.qt5compat
+    qt6.qtwayland
+  ];
+
+  installFlags = [ "INSTALL_ROOT=$(out)" ];
+
+  meta = {
+    description = "Simple, distraction-free writing environment";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [
+      madjar
+      kashw2
+    ];
+    platforms = lib.platforms.linux;
+    homepage = "https://gottcode.org/focuswriter/";
+    mainProgram = "focuswriter";
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 26669ffe930c..bac6de25f7fe 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10079,8 +10079,6 @@ with pkgs;
     hamlib = hamlib_4;
   };
 
-  focuswriter = qt6Packages.callPackage ../applications/editors/focuswriter { };
-
   fossil = callPackage ../applications/version-management/fossil {
     sqlite = sqlite.override { enableDeserialize = true; };
   };
