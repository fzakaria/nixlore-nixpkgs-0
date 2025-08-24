From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] kdePackages.sierra-breeze-enhanced: migrate to by-name, switch to qt6 unstable
Date: Sun, 24 Aug 2025 15:10:02 +0000
Message-ID: <436501.patch.14b05bf9938e@nixpkgs.nixlore.dev>
In-Reply-To: <436501@nixpkgs.nixlore.dev>
References: <436501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436501/commits/14b05bf9938e2426fc662b3e9f8f8e3f5beb9462
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../si/sierra-breeze-enhanced/package.nix     | 41 +++++++++++++++++++
 .../sierra-breeze-enhanced/default.nix        | 41 -------------------
 pkgs/top-level/qt6-packages.nix               |  2 +-
 3 files changed, 42 insertions(+), 42 deletions(-)
 create mode 100644 pkgs/by-name/si/sierra-breeze-enhanced/package.nix
 delete mode 100644 pkgs/data/themes/kwin-decorations/sierra-breeze-enhanced/default.nix

diff --git a/pkgs/by-name/si/sierra-breeze-enhanced/package.nix b/pkgs/by-name/si/sierra-breeze-enhanced/package.nix
new file mode 100644
index 000000000000..0014f68370cb
--- /dev/null
+++ b/pkgs/by-name/si/sierra-breeze-enhanced/package.nix
@@ -0,0 +1,41 @@
+{
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  extra-cmake-modules,
+  wrapQtAppsHook,
+  kwin,
+  lib,
+}:
+stdenv.mkDerivation rec {
+  pname = "sierra-breeze-enhanced";
+  version = "2.1.1-unstable-2025-10-14";
+
+  src = fetchFromGitHub {
+    owner = "kupiqu";
+    repo = "SierraBreezeEnhanced";
+    rev = "4a4f085aa5c48ad11071dee4e92289c2cc4a36cd";
+    hash = "sha256-dOIC2EQqninEIktVK6dLctzN/IiQIRvp1Qmcop9h7Dw=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    extra-cmake-modules
+    wrapQtAppsHook
+  ];
+  buildInputs = [ kwin ];
+
+  cmakeFlags = [
+    "-DCMAKE_INSTALL_PREFIX=$out"
+    "-DBUILD_TESTING=OFF"
+    "-DKDE_INSTALL_USE_QT_SYS_PATHS=ON"
+  ];
+
+  meta = {
+    description = "OSX-like window decoration for KDE Plasma written in C++";
+    homepage = "https://github.com/kupiqu/SierraBreezeEnhanced";
+    changelog = "https://github.com/kupiqu/SierraBreezeEnhanced/releases/tag/V${version}";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ A1ca7raz ];
+  };
+}
diff --git a/pkgs/data/themes/kwin-decorations/sierra-breeze-enhanced/default.nix b/pkgs/data/themes/kwin-decorations/sierra-breeze-enhanced/default.nix
deleted file mode 100644
index 835c51aaa9d8..000000000000
--- a/pkgs/data/themes/kwin-decorations/sierra-breeze-enhanced/default.nix
+++ /dev/null
@@ -1,41 +0,0 @@
-{
-  stdenv,
-  fetchFromGitHub,
-  cmake,
-  extra-cmake-modules,
-  wrapQtAppsHook,
-  kwin,
-  lib,
-}:
-stdenv.mkDerivation rec {
-  pname = "sierra-breeze-enhanced";
-  version = "2.1.1";
-
-  src = fetchFromGitHub {
-    owner = "kupiqu";
-    repo = "SierraBreezeEnhanced";
-    rev = if version == "2.1.1" then "V.2.1.1" else "V${version}";
-    hash = "sha256-7mQnJCQr/zm9zEdg2JPr7jQn8uajyCXvyYRQZWxG+Q8=";
-  };
-
-  nativeBuildInputs = [
-    cmake
-    extra-cmake-modules
-    wrapQtAppsHook
-  ];
-  buildInputs = [ kwin ];
-
-  cmakeFlags = [
-    "-DCMAKE_INSTALL_PREFIX=$out"
-    "-DBUILD_TESTING=OFF"
-    "-DKDE_INSTALL_USE_QT_SYS_PATHS=ON"
-  ];
-
-  meta = {
-    description = "OSX-like window decoration for KDE Plasma written in C++";
-    homepage = "https://github.com/kupiqu/SierraBreezeEnhanced";
-    changelog = "https://github.com/kupiqu/SierraBreezeEnhanced/releases/tag/V${version}";
-    license = lib.licenses.gpl3Only;
-    maintainers = with lib.maintainers; [ A1ca7raz ];
-  };
-}
diff --git a/pkgs/top-level/qt6-packages.nix b/pkgs/top-level/qt6-packages.nix
index 42d87e0f4d62..dad5469734b7 100644
--- a/pkgs/top-level/qt6-packages.nix
+++ b/pkgs/top-level/qt6-packages.nix
@@ -142,7 +142,7 @@ makeScopeWithSplicing' {
       sddm = kdePackages.callPackage ../applications/display-managers/sddm { };
 
       sierra-breeze-enhanced =
-        kdePackages.callPackage ../data/themes/kwin-decorations/sierra-breeze-enhanced
+        kdePackages.callPackage ../by-name/si/sierra-breeze-enhanced/package.nix
           { };
 
       signond = callPackage ../development/libraries/signond { };
