From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aritim-dark: fix typo in name
Date: Sun, 27 Jul 2025 11:28:10 +0000
Message-ID: <428821.patch.14d6af58416b@nixpkgs.nixlore.dev>
In-Reply-To: <428821@nixpkgs.nixlore.dev>
References: <428821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428821/commits/14d6af58416b9f72d3ecda1aa010a919c150d4d4
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/aritim-dark/package.nix | 39 +++++++++++++++++++++++++
 pkgs/by-name/ar/artim-dark/package.nix  | 39 -------------------------
 pkgs/top-level/aliases.nix              |  1 +
 3 files changed, 40 insertions(+), 39 deletions(-)
 create mode 100644 pkgs/by-name/ar/aritim-dark/package.nix
 delete mode 100644 pkgs/by-name/ar/artim-dark/package.nix

diff --git a/pkgs/by-name/ar/aritim-dark/package.nix b/pkgs/by-name/ar/aritim-dark/package.nix
new file mode 100644
index 000000000000..e57692cddc64
--- /dev/null
+++ b/pkgs/by-name/ar/aritim-dark/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+}:
+
+stdenvNoCC.mkDerivation {
+  pname = "aritim-dark";
+  version = "unstable-2021-12-29";
+
+  src = fetchFromGitHub {
+    owner = "Mrcuve0";
+    repo = "Aritim-Dark";
+    rev = "99cd330a1ab4814260e28f15431e3338a1103668";
+    hash = "sha256-xGnw5KpXbVyDdTuAkav1Hec6bitpZdPzZk0xv7WHTdY=";
+  };
+
+  dontBuild = true;
+  installPhase = ''
+    mkdir -p $out/share/plasma/desktoptheme
+    cp -R KDE/plasmaTheme/Aritim-Dark* $out/share/plasma/desktoptheme
+    mkdir -p $out/share/aurorae/themes
+    cp -R KDE/auroraeTheme $out/share/aurorae/themes/Aritim-Dark
+    mkdir -p $out/share/color-schemes
+    cp -R KDE/colorScheme/*.colors $out/share/color-schemes
+    mkdir -p $out/share/plasma/look-and-feel
+    cp -R KDE/globalTheme $out/share/plasma/look-and-feel/Aritim-Dark
+    mkdir -p $out/share/themes
+    cp -R GTK $out/share/themes/Aritim-Dark
+  '';
+
+  meta = {
+    description = "Dark theme deeply inspired by the Ayu Dark color palette";
+    homepage = "https://github.com/Mrcuve0/Aritim-Dark";
+    license = with lib.licenses; [ gpl3Only ];
+    platforms = lib.platforms.unix;
+    maintainers = [ lib.maintainers.pasqui23 ];
+  };
+}
diff --git a/pkgs/by-name/ar/artim-dark/package.nix b/pkgs/by-name/ar/artim-dark/package.nix
deleted file mode 100644
index 28ddbd58212c..000000000000
--- a/pkgs/by-name/ar/artim-dark/package.nix
+++ /dev/null
@@ -1,39 +0,0 @@
-{
-  lib,
-  stdenvNoCC,
-  fetchFromGitHub,
-}:
-
-stdenvNoCC.mkDerivation {
-  pname = "artim-dark";
-  version = "unstable-2021-12-29";
-
-  src = fetchFromGitHub {
-    owner = "Mrcuve0";
-    repo = "Aritim-Dark";
-    rev = "99cd330a1ab4814260e28f15431e3338a1103668";
-    hash = "sha256-xGnw5KpXbVyDdTuAkav1Hec6bitpZdPzZk0xv7WHTdY=";
-  };
-
-  dontBuild = true;
-  installPhase = ''
-    mkdir -p $out/share/plasma/desktoptheme
-    cp -R KDE/plasmaTheme/Aritim-Dark* $out/share/plasma/desktoptheme
-    mkdir -p $out/share/aurorae/themes
-    cp -R KDE/auroraeTheme $out/share/aurorae/themes/Aritim-Dark
-    mkdir -p $out/share/color-schemes
-    cp -R KDE/colorScheme/*.colors $out/share/color-schemes
-    mkdir -p $out/share/plasma/look-and-feel
-    cp -R KDE/globalTheme $out/share/plasma/look-and-feel/Aritim-Dark
-    mkdir -p $out/share/themes
-    cp -R GTK $out/share/themes/Aritim-Dark
-  '';
-
-  meta = {
-    description = "Dark theme deeply inspired by the Ayu Dark color palette";
-    homepage = "https://github.com/Mrcuve0/Aritim-Dark";
-    license = with lib.licenses; [ gpl3Only ];
-    platforms = lib.platforms.unix;
-    maintainers = [ lib.maintainers.pasqui23 ];
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 18301d2969b1..1ae05201e429 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -304,6 +304,7 @@ mapAliases {
   archipelago-minecraft = throw "archipelago-minecraft has been removed, as upstream no longer ships minecraft as a default APWorld."; # Added 2025-07-15
   argo = argo-workflows; # Added 2025-02-01
   aria = aria2; # Added 2024-03-26
+  artim-dark = aritim-dark; # Added 2025-07-27
   armcord = throw "ArmCord was renamed to legcord by the upstream developers. Action is required to migrate configurations between the two applications. Please see this PR for more details: https://github.com/NixOS/nixpkgs/pull/347971"; # Added 2024-10-11
   aseprite-unfree = aseprite; # Added 2023-08-26
   asitop = macpm; # 'macpm' is a better-maintained downstream; keep 'asitop' for backwards-compatibility
