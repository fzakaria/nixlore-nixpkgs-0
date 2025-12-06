From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/16] flat-remix-icon-theme: move to by-name/
Date: Sat, 06 Dec 2025 02:25:32 +0000
Message-ID: <468303.patch.268f697cde11@nixpkgs.nixlore.dev>
In-Reply-To: <468303@nixpkgs.nixlore.dev>
References: <468303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468303/commits/268f697cde1117e737a9b22588d2669fe5ba8517
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../fl/flat-remix-icon-theme/package.nix      | 56 +++++++++++++++++++
 .../icons/flat-remix-icon-theme/default.nix   | 56 -------------------
 pkgs/top-level/all-packages.nix               |  3 -
 3 files changed, 56 insertions(+), 59 deletions(-)
 create mode 100644 pkgs/by-name/fl/flat-remix-icon-theme/package.nix
 delete mode 100644 pkgs/data/icons/flat-remix-icon-theme/default.nix

diff --git a/pkgs/by-name/fl/flat-remix-icon-theme/package.nix b/pkgs/by-name/fl/flat-remix-icon-theme/package.nix
new file mode 100644
index 000000000000..18f55e5cbda9
--- /dev/null
+++ b/pkgs/by-name/fl/flat-remix-icon-theme/package.nix
@@ -0,0 +1,56 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+  gtk3,
+  pantheon,
+  gnome-icon-theme,
+  hicolor-icon-theme,
+  libsForQt5,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "flat-remix-icon-theme";
+  version = "20240201";
+
+  src = fetchFromGitHub {
+    owner = "daniruiz";
+    repo = "flat-remix";
+    tag = finalAttrs.version;
+    hash = "sha256-3TkBRgoT2AW0Sb0CrXdxh53/jYARAMFC/TIj/r/zruo=";
+  };
+
+  nativeBuildInputs = [
+    gtk3
+  ];
+
+  propagatedBuildInputs = [
+    libsForQt5.breeze-icons
+    pantheon.elementary-icon-theme
+    gnome-icon-theme
+    hicolor-icon-theme
+  ];
+
+  dontFixup = true;
+  dontDropIconThemeCache = true;
+
+  installPhase = ''
+    mkdir -p $out/share/icons
+    mv Flat-Remix* $out/share/icons/
+
+    for theme in $out/share/icons/*; do
+      gtk-update-icon-cache $theme
+    done
+    symlinkParentIconThemes
+    recordPropagatedDependencies
+  '';
+
+  meta = {
+    description = "Flat remix is a pretty simple icon theme inspired on material design";
+    homepage = "https://drasite.com/flat-remix";
+    license = with lib.licenses; [ gpl3Only ];
+    # breeze-icons and pantheon.elementary-icon-theme dependencies are restricted to linux
+    platforms = lib.platforms.linux;
+    maintainers = [ ];
+  };
+})
diff --git a/pkgs/data/icons/flat-remix-icon-theme/default.nix b/pkgs/data/icons/flat-remix-icon-theme/default.nix
deleted file mode 100644
index ad9d166a5a6b..000000000000
--- a/pkgs/data/icons/flat-remix-icon-theme/default.nix
+++ /dev/null
@@ -1,56 +0,0 @@
-{
-  lib,
-  stdenvNoCC,
-  fetchFromGitHub,
-  gtk3,
-  breeze-icons,
-  pantheon,
-  gnome-icon-theme,
-  hicolor-icon-theme,
-}:
-
-stdenvNoCC.mkDerivation rec {
-  pname = "flat-remix-icon-theme";
-  version = "20240201";
-
-  src = fetchFromGitHub {
-    owner = "daniruiz";
-    repo = "flat-remix";
-    rev = version;
-    sha256 = "sha256-3TkBRgoT2AW0Sb0CrXdxh53/jYARAMFC/TIj/r/zruo=";
-  };
-
-  nativeBuildInputs = [
-    gtk3
-  ];
-
-  propagatedBuildInputs = [
-    breeze-icons
-    pantheon.elementary-icon-theme
-    gnome-icon-theme
-    hicolor-icon-theme
-  ];
-
-  dontFixup = true;
-  dontDropIconThemeCache = true;
-
-  installPhase = ''
-    mkdir -p $out/share/icons
-    mv Flat-Remix* $out/share/icons/
-
-    for theme in $out/share/icons/*; do
-      gtk-update-icon-cache $theme
-    done
-    symlinkParentIconThemes
-    recordPropagatedDependencies
-  '';
-
-  meta = with lib; {
-    description = "Flat remix is a pretty simple icon theme inspired on material design";
-    homepage = "https://drasite.com/flat-remix";
-    license = with licenses; [ gpl3Only ];
-    # breeze-icons and pantheon.elementary-icon-theme dependencies are restricted to linux
-    platforms = platforms.linux;
-    maintainers = [ ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6adc455d2e9c..e699afd9cdba 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10335,9 +10335,6 @@ with pkgs;
 
   moeli = eduli;
 
-  flat-remix-icon-theme = callPackage ../data/icons/flat-remix-icon-theme {
-    inherit (plasma5Packages) breeze-icons;
-  };
   font-awesome_4 = (callPackage ../data/fonts/font-awesome { }).v4;
   font-awesome_5 = (callPackage ../data/fonts/font-awesome { }).v5;
   font-awesome_6 = (callPackage ../data/fonts/font-awesome { }).v6;
