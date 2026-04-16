From: "GraysonTinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] suwidgets: migrate to by-name
Date: Thu, 16 Apr 2026 14:05:18 +0000
Message-ID: <510598.patch.4585fcbefaa1@nixpkgs.nixlore.dev>
In-Reply-To: <510598@nixpkgs.nixlore.dev>
References: <510598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510598/commits/4585fcbefaa15795c87bb1057c0f83ba53c7a116
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/radio/suwidgets/default.nix | 55 -------------------
 pkgs/by-name/su/suwidgets/package.nix         | 54 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 54 insertions(+), 57 deletions(-)
 delete mode 100644 pkgs/applications/radio/suwidgets/default.nix
 create mode 100644 pkgs/by-name/su/suwidgets/package.nix

diff --git a/pkgs/applications/radio/suwidgets/default.nix b/pkgs/applications/radio/suwidgets/default.nix
deleted file mode 100644
index f32e5d7cef25..000000000000
--- a/pkgs/applications/radio/suwidgets/default.nix
+++ /dev/null
@@ -1,55 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  qmake,
-  qtbase,
-  pkg-config,
-  sigutils,
-  fftwSinglePrec,
-}:
-
-stdenv.mkDerivation {
-  pname = "suwidgets";
-  version = "unstable-2022-04-03";
-
-  src = fetchFromGitHub {
-    owner = "BatchDrake";
-    repo = "SuWidgets";
-    rev = "826b3eeae5b682dc063f53b427caa9c7c48131ea";
-    sha256 = "sha256-cyFLsP+8GbALdlgEnVX4201Qq/KAxb/Vv+sJqbFpvUk=";
-  };
-
-  dontWrapQtApps = true;
-
-  postPatch = ''
-    substituteInPlace SuWidgets.pri \
-      --replace "PKGCONFIG += sigutils fftw3" "PKGCONFIG += sigutils fftw3f"
-  '';
-
-  nativeBuildInputs = [
-    qmake
-    pkg-config
-  ];
-
-  buildInputs = [
-    qtbase
-    sigutils
-    fftwSinglePrec
-  ];
-
-  qmakeFlags = [
-    "SuWidgetsLib.pro"
-  ];
-
-  meta = {
-    description = "Sigutils-related widgets";
-    homepage = "https://github.com/BatchDrake/SuWidgets";
-    license = lib.licenses.gpl3;
-    platforms = lib.platforms.all;
-    maintainers = with lib.maintainers; [
-      polygon
-      oxapentane
-    ];
-  };
-}
diff --git a/pkgs/by-name/su/suwidgets/package.nix b/pkgs/by-name/su/suwidgets/package.nix
new file mode 100644
index 000000000000..9bf543090671
--- /dev/null
+++ b/pkgs/by-name/su/suwidgets/package.nix
@@ -0,0 +1,54 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  libsForQt5,
+  pkg-config,
+  sigutils,
+  fftwSinglePrec,
+}:
+
+stdenv.mkDerivation {
+  pname = "suwidgets";
+  version = "unstable-2022-04-03";
+
+  src = fetchFromGitHub {
+    owner = "BatchDrake";
+    repo = "SuWidgets";
+    rev = "826b3eeae5b682dc063f53b427caa9c7c48131ea";
+    sha256 = "sha256-cyFLsP+8GbALdlgEnVX4201Qq/KAxb/Vv+sJqbFpvUk=";
+  };
+
+  dontWrapQtApps = true;
+
+  postPatch = ''
+    substituteInPlace SuWidgets.pri \
+      --replace "PKGCONFIG += sigutils fftw3" "PKGCONFIG += sigutils fftw3f"
+  '';
+
+  nativeBuildInputs = [
+    libsForQt5.qmake
+    pkg-config
+  ];
+
+  buildInputs = [
+    libsForQt5.qtbase
+    sigutils
+    fftwSinglePrec
+  ];
+
+  qmakeFlags = [
+    "SuWidgetsLib.pro"
+  ];
+
+  meta = {
+    description = "Sigutils-related widgets";
+    homepage = "https://github.com/BatchDrake/SuWidgets";
+    license = lib.licenses.gpl3;
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [
+      polygon
+      oxapentane
+    ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index dd0648ea447b..dbd14bed93e4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7440,8 +7440,6 @@ with pkgs;
 
   inherit (python3Packages) sphinxHook;
 
-  suwidgets = libsForQt5.callPackage ../applications/radio/suwidgets { };
-
   sqlite = lowPrio (callPackage ../development/libraries/sqlite { });
 
   unqlite = lowPrio (callPackage ../development/libraries/unqlite { });
