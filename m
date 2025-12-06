From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/16] la-capitaine-icon-theme: move to by-name/
Date: Sat, 06 Dec 2025 02:25:39 +0000
Message-ID: <468303.patch.4f309491497e@nixpkgs.nixlore.dev>
In-Reply-To: <468303@nixpkgs.nixlore.dev>
References: <468303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468303/commits/4f309491497e28626bef80e11f2dfddfb5a9ecfe
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../la/la-capitaine-icon-theme/package.nix    | 57 +++++++++++++++++++
 .../icons/la-capitaine-icon-theme/default.nix | 57 -------------------
 pkgs/top-level/all-packages.nix               |  5 --
 3 files changed, 57 insertions(+), 62 deletions(-)
 create mode 100644 pkgs/by-name/la/la-capitaine-icon-theme/package.nix
 delete mode 100644 pkgs/data/icons/la-capitaine-icon-theme/default.nix

diff --git a/pkgs/by-name/la/la-capitaine-icon-theme/package.nix b/pkgs/by-name/la/la-capitaine-icon-theme/package.nix
new file mode 100644
index 000000000000..e3dd010f7098
--- /dev/null
+++ b/pkgs/by-name/la/la-capitaine-icon-theme/package.nix
@@ -0,0 +1,57 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+  gnome-icon-theme,
+  hicolor-icon-theme,
+  pantheon,
+  libsForQt5,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "la-capitaine-icon-theme";
+  version = "0.6.2";
+
+  src = fetchFromGitHub {
+    owner = "keeferrourke";
+    repo = "la-capitaine-icon-theme";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-+n+GN5sCcWTyAigtgyudliOTulP7ECoOCYdm01trokU=";
+  };
+
+  propagatedBuildInputs = [
+    libsForQt5.breeze-icons
+    pantheon.elementary-icon-theme
+    gnome-icon-theme
+    hicolor-icon-theme
+  ];
+
+  dontDropIconThemeCache = true;
+
+  postPatch = ''
+    patchShebangs configure
+
+    substituteInPlace configure \
+      --replace 'DISTRO=$(format "$(lsb_release -si 2>/dev/null)")' 'DISTRO=nixos'
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/share/icons/la-capitaine-icon-theme
+    cp -a * $out/share/icons/la-capitaine-icon-theme
+    rm $out/share/icons/la-capitaine-icon-theme/{configure,COPYING,LICENSE,*.md}
+    cp "$out/share/icons/la-capitaine-icon-theme/places/scalable/"distributor-logo-{archlinux,debian,kubuntu}.svg "$out/share/icons/la-capitaine-icon-theme/apps/scalable/"
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Icon theme inspired by macOS and Google's Material Design";
+    homepage = "https://github.com/keeferrourke/la-capitaine-icon-theme";
+    license = with lib.licenses; [
+      gpl3Plus
+      mit
+    ];
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ romildo ];
+  };
+})
diff --git a/pkgs/data/icons/la-capitaine-icon-theme/default.nix b/pkgs/data/icons/la-capitaine-icon-theme/default.nix
deleted file mode 100644
index bf0df6858f0c..000000000000
--- a/pkgs/data/icons/la-capitaine-icon-theme/default.nix
+++ /dev/null
@@ -1,57 +0,0 @@
-{
-  lib,
-  stdenvNoCC,
-  fetchFromGitHub,
-  breeze-icons,
-  elementary-icon-theme,
-  gnome-icon-theme,
-  hicolor-icon-theme,
-}:
-
-stdenvNoCC.mkDerivation rec {
-  pname = "la-capitaine-icon-theme";
-  version = "0.6.2";
-
-  src = fetchFromGitHub {
-    owner = "keeferrourke";
-    repo = "la-capitaine-icon-theme";
-    tag = "v${version}";
-    hash = "sha256-+n+GN5sCcWTyAigtgyudliOTulP7ECoOCYdm01trokU=";
-  };
-
-  propagatedBuildInputs = [
-    breeze-icons
-    elementary-icon-theme
-    gnome-icon-theme
-    hicolor-icon-theme
-  ];
-
-  dontDropIconThemeCache = true;
-
-  postPatch = ''
-    patchShebangs configure
-
-    substituteInPlace configure \
-      --replace 'DISTRO=$(format "$(lsb_release -si 2>/dev/null)")' 'DISTRO=nixos'
-  '';
-
-  installPhase = ''
-    runHook preInstall
-    mkdir -p $out/share/icons/$pname
-    cp -a * $out/share/icons/$pname
-    rm $out/share/icons/$pname/{configure,COPYING,LICENSE,*.md}
-    cp "$out/share/icons/$pname/places/scalable/"distributor-logo-{archlinux,debian,kubuntu}.svg "$out/share/icons/$pname/apps/scalable/"
-    runHook postInstall
-  '';
-
-  meta = with lib; {
-    description = "Icon theme inspired by macOS and Google's Material Design";
-    homepage = "https://github.com/keeferrourke/la-capitaine-icon-theme";
-    license = with licenses; [
-      gpl3Plus
-      mit
-    ];
-    platforms = platforms.linux;
-    maintainers = with maintainers; [ romildo ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5b757354a103..61edfb3e85b1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10377,11 +10377,6 @@ with pkgs;
     kdePackages.callPackage ../data/themes/kwin-decorations/kde-rounded-corners
       { };
 
-  la-capitaine-icon-theme = callPackage ../data/icons/la-capitaine-icon-theme {
-    inherit (plasma5Packages) breeze-icons;
-    inherit (pantheon) elementary-icon-theme;
-  };
-
   inherit (callPackages ../data/fonts/liberation-fonts { })
     liberation_ttf_v1
     liberation_ttf_v2
