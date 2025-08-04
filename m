From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] utterly-nord-plasma: migrate to by-name
Date: Mon, 04 Aug 2025 15:31:26 +0000
Message-ID: <430971.patch.80b37887c2af@nixpkgs.nixlore.dev>
In-Reply-To: <430971@nixpkgs.nixlore.dev>
References: <430971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430971/commits/80b37887c2af35c6f5984df1cb046d318212586d
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

utterly-nord-plasma: refactor package definitions and meta

utterly-nord-plasma: remove rec
---
 .../ut/utterly-nord-plasma/package.nix        | 60 +++++++++++++++++
 .../themes/utterly-nord-plasma/default.nix    | 64 -------------------
 pkgs/top-level/all-packages.nix               |  5 --
 3 files changed, 60 insertions(+), 69 deletions(-)
 create mode 100644 pkgs/by-name/ut/utterly-nord-plasma/package.nix
 delete mode 100644 pkgs/data/themes/utterly-nord-plasma/default.nix

diff --git a/pkgs/by-name/ut/utterly-nord-plasma/package.nix b/pkgs/by-name/ut/utterly-nord-plasma/package.nix
new file mode 100644
index 000000000000..6e27725a1c30
--- /dev/null
+++ b/pkgs/by-name/ut/utterly-nord-plasma/package.nix
@@ -0,0 +1,60 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  kdePackages,
+}:
+
+stdenv.mkDerivation {
+  pname = "utterly-nord-plasma";
+  version = "3.2";
+
+  src = fetchFromGitHub {
+    owner = "HimDek";
+    repo = "utterly-nord-plasma";
+    rev = "e513b4dfeddd587a34bfdd9ba6b1d1eac8ecadf5";
+    hash = "sha256-moLgBFR+BgoiEBzV3y/LA6JZfLHrG1weL1+h8LN9ztA=";
+  };
+
+  propagatedUserEnvPkgs = with kdePackages; [
+    breeze-icons
+    kdeclarative
+    kirigami
+    libplasma
+    plasma-workspace
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/share/{color-schemes,Kvantum,plasma/look-and-feel,sddm/themes,wallpapers,konsole}
+
+    cp -a look-and-feel $out/share/plasma/look-and-feel/Utterly-Nord
+    cp -a look-and-feel-solid $out/share/plasma/look-and-feel/Utterly-Nord-Solid
+    cp -a look-and-feel-light $out/share/plasma/look-and-feel/Utterly-Nord-Light
+    cp -a look-and-feel-light-solid $out/share/plasma/look-and-feel/Utterly-Nord-Light-Solid
+
+    cp -a *.colors $out/share/color-schemes/
+
+    cp -a wallpaper $out/share/wallpapers/Utterly-Nord
+
+    cp -a kvantum $out/share/Kvantum/Utterly-Nord
+    cp -a kvantum-solid $out/share/Kvantum/Utterly-Nord-Solid
+    cp -a kvantum-light $out/share/Kvantum/Utterly-Nord-Light
+    cp -a kvantum-light-solid $out/share/Kvantum/Utterly-Nord-Light-Solid
+
+    cp -a *.colorscheme $out/share/konsole/
+
+    cp -a sddm $out/share/sddm/themes/Utterly-Nord
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Plasma theme with Nordic Colors, transparency, blur and round edges for UI elements";
+    homepage = "https://himdek.com/Utterly-Nord-Plasma/";
+    license = lib.licenses.gpl2Plus;
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ romildo ];
+  };
+}
diff --git a/pkgs/data/themes/utterly-nord-plasma/default.nix b/pkgs/data/themes/utterly-nord-plasma/default.nix
deleted file mode 100644
index b181ca18c566..000000000000
--- a/pkgs/data/themes/utterly-nord-plasma/default.nix
+++ /dev/null
@@ -1,64 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  breeze-icons,
-  kdeclarative,
-  kirigami,
-  plasma-framework,
-  plasma-workspace,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "utterly-nord-plasma";
-  version = "3.2";
-
-  src = fetchFromGitHub {
-    owner = "HimDek";
-    repo = pname;
-    rev = "e513b4dfeddd587a34bfdd9ba6b1d1eac8ecadf5";
-    hash = "sha256-moLgBFR+BgoiEBzV3y/LA6JZfLHrG1weL1+h8LN9ztA=";
-  };
-
-  propagatedUserEnvPkgs = [
-    breeze-icons
-    kdeclarative
-    kirigami
-    plasma-framework
-    plasma-workspace
-  ];
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out/share/{color-schemes,Kvantum,plasma/look-and-feel,sddm/themes,wallpapers,konsole}
-
-    cp -a look-and-feel $out/share/plasma/look-and-feel/Utterly-Nord
-    cp -a look-and-feel-solid $out/share/plasma/look-and-feel/Utterly-Nord-Solid
-    cp -a look-and-feel-light $out/share/plasma/look-and-feel/Utterly-Nord-Light
-    cp -a look-and-feel-light-solid $out/share/plasma/look-and-feel/Utterly-Nord-Light-Solid
-
-    cp -a *.colors $out/share/color-schemes/
-
-    cp -a wallpaper $out/share/wallpapers/Utterly-Nord
-
-    cp -a kvantum $out/share/Kvantum/Utterly-Nord
-    cp -a kvantum-solid $out/share/Kvantum/Utterly-Nord-Solid
-    cp -a kvantum-light $out/share/Kvantum/Utterly-Nord-Light
-    cp -a kvantum-light-solid $out/share/Kvantum/Utterly-Nord-Light-Solid
-
-    cp -a *.colorscheme $out/share/konsole/
-
-    cp -a sddm $out/share/sddm/themes/Utterly-Nord
-
-    runHook postInstall
-  '';
-
-  meta = with lib; {
-    description = "Plasma theme with Nordic Colors, transparency, blur and round edges for UI elements";
-    homepage = "https://himdek.com/Utterly-Nord-Plasma/";
-    license = licenses.gpl2Plus;
-    platforms = platforms.all;
-    maintainers = [ maintainers.romildo ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index bd14647a4149..df12cf5bc153 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11579,11 +11579,6 @@ with pkgs;
 
   tex-gyre-math = callPackages ../data/fonts/tex-gyre-math { };
 
-  utterly-nord-plasma = kdePackages.callPackage ../data/themes/utterly-nord-plasma {
-    # renamed in KF6
-    plasma-framework = kdePackages.libplasma;
-  };
-
   whitesur-kde = kdePackages.callPackage ../data/themes/whitesur-kde { };
 
   xkeyboard_config = xkeyboard-config;
