From: "magicquark" <198001825+magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] icemon: migrate to pkgs/by-name
Date: Thu, 25 Dec 2025 00:28:23 +0000
Message-ID: <473966.patch.c76a649c6028@nixpkgs.nixlore.dev>
In-Reply-To: <473966@nixpkgs.nixlore.dev>
References: <473966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473966/commits/c76a649c6028e5b5301dcbe934bc568be26f523b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 9381ddc2fe51ac6b452abed2219ad57cb01c0a37)
---
 .../networking/icemon/default.nix             | 49 -------------------
 pkgs/by-name/ic/icemon/package.nix            | 48 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 48 insertions(+), 51 deletions(-)
 delete mode 100644 pkgs/applications/networking/icemon/default.nix
 create mode 100644 pkgs/by-name/ic/icemon/package.nix

diff --git a/pkgs/applications/networking/icemon/default.nix b/pkgs/applications/networking/icemon/default.nix
deleted file mode 100644
index 7b7405f99d2f..000000000000
--- a/pkgs/applications/networking/icemon/default.nix
+++ /dev/null
@@ -1,49 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  mkDerivation,
-  qtbase,
-  cmake,
-  extra-cmake-modules,
-  icecream,
-  libcap_ng,
-  lzo,
-  zstd,
-  libarchive,
-  wrapQtAppsHook,
-}:
-
-mkDerivation rec {
-  pname = "icemon";
-  version = "3.3";
-
-  src = fetchFromGitHub {
-    owner = "icecc";
-    repo = "icemon";
-    rev = "v${version}";
-    sha256 = "09jnipr67dhawbxfn69yh7mmjrkylgiqmd0gmc2limd3z15d7pgc";
-  };
-
-  nativeBuildInputs = [
-    cmake
-    extra-cmake-modules
-    wrapQtAppsHook
-  ];
-  buildInputs = [
-    icecream
-    qtbase
-    libcap_ng
-    lzo
-    zstd
-    libarchive
-  ];
-
-  meta = {
-    description = "Icecream GUI Monitor";
-    inherit (src.meta) homepage;
-    license = lib.licenses.gpl2;
-    maintainers = with lib.maintainers; [ emantor ];
-    platforms = with lib.platforms; linux ++ darwin;
-    mainProgram = "icemon";
-  };
-}
diff --git a/pkgs/by-name/ic/icemon/package.nix b/pkgs/by-name/ic/icemon/package.nix
new file mode 100644
index 000000000000..89519241d280
--- /dev/null
+++ b/pkgs/by-name/ic/icemon/package.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  extra-cmake-modules,
+  icecream,
+  libcap_ng,
+  libsForQt5,
+  lzo,
+  zstd,
+  libarchive,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "icemon";
+  version = "3.3";
+
+  src = fetchFromGitHub {
+    owner = "icecc";
+    repo = "icemon";
+    rev = "v${version}";
+    sha256 = "09jnipr67dhawbxfn69yh7mmjrkylgiqmd0gmc2limd3z15d7pgc";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    extra-cmake-modules
+    libsForQt5.wrapQtAppsHook
+  ];
+  buildInputs = [
+    icecream
+    libsForQt5.qtbase
+    libcap_ng
+    lzo
+    zstd
+    libarchive
+  ];
+
+  meta = {
+    description = "Icecream GUI Monitor";
+    inherit (src.meta) homepage;
+    license = lib.licenses.gpl2;
+    maintainers = with lib.maintainers; [ emantor ];
+    platforms = with lib.platforms; linux ++ darwin;
+    mainProgram = "icemon";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 22584d8faf08..1cb5f60ace1d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3001,8 +3001,6 @@ with pkgs;
 
   hyphenDicts = recurseIntoAttrs (callPackages ../development/libraries/hyphen/dictionaries.nix { });
 
-  icemon = libsForQt5.callPackage ../applications/networking/icemon { };
-
   icepeak = haskell.lib.compose.justStaticExecutables haskellPackages.icepeak;
 
   ihaskell = callPackage ../development/tools/haskell/ihaskell/wrapper.nix {
