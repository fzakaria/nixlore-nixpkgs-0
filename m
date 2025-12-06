From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/16] beauty-line-icon-theme: move to by-name/
Date: Sat, 06 Dec 2025 02:25:37 +0000
Message-ID: <468303.patch.86746f410aad@nixpkgs.nixlore.dev>
In-Reply-To: <468303@nixpkgs.nixlore.dev>
References: <468303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468303/commits/86746f410aad672602d2e7c581a4f7b41238af45
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../be/beauty-line-icon-theme/package.nix     | 63 +++++++++++++++++++
 .../icons/beauty-line-icon-theme/default.nix  | 63 -------------------
 pkgs/top-level/all-packages.nix               |  4 --
 3 files changed, 63 insertions(+), 67 deletions(-)
 create mode 100644 pkgs/by-name/be/beauty-line-icon-theme/package.nix
 delete mode 100644 pkgs/data/icons/beauty-line-icon-theme/default.nix

diff --git a/pkgs/by-name/be/beauty-line-icon-theme/package.nix b/pkgs/by-name/be/beauty-line-icon-theme/package.nix
new file mode 100644
index 000000000000..c92199cd7dc0
--- /dev/null
+++ b/pkgs/by-name/be/beauty-line-icon-theme/package.nix
@@ -0,0 +1,63 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitLab,
+  gtk3,
+  gnome-icon-theme,
+  hicolor-icon-theme,
+  mint-x-icons,
+  pantheon,
+  jdupes,
+  libsForQt5,
+}:
+
+stdenvNoCC.mkDerivation {
+  pname = "BeautyLine";
+  version = "2.4";
+
+  src = fetchFromGitLab {
+    owner = "garuda-linux";
+    repo = "themes-and-settings/artwork/beautyline";
+    rev = "0df6f5df71c19496f9a873f8a52fbb5e84e95b12";
+    hash = "sha256-SsYW4H1qam7kQJ3E4/vHJJOv2E4Pdk3itGncWa6YTqw=";
+  };
+
+  nativeBuildInputs = [
+    jdupes
+    gtk3
+  ];
+
+  # ubuntu-mono is also required but missing in ubuntu-themes (please add it if it is packaged at some point)
+  propagatedBuildInputs = [
+    libsForQt5.breeze-icons
+    gnome-icon-theme
+    hicolor-icon-theme
+    mint-x-icons
+    pantheon.elementary-icon-theme
+  ];
+
+  dontDropIconThemeCache = true;
+
+  dontPatchELF = true;
+  dontRewriteSymlinks = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/share/icons/BeautyLine
+    cp -r * $out/share/icons/BeautyLine/
+    gtk-update-icon-cache $out/share/icons/BeautyLine
+
+    jdupes --link-soft --recurse $out/share
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "BeautyLine icon theme";
+    homepage = "https://www.gnome-look.org/p/1425426/";
+    platforms = lib.platforms.linux;
+    license = lib.licenses.publicDomain;
+    maintainers = with lib.maintainers; [ lwb-2021 ];
+  };
+}
diff --git a/pkgs/data/icons/beauty-line-icon-theme/default.nix b/pkgs/data/icons/beauty-line-icon-theme/default.nix
deleted file mode 100644
index af4c09e9adff..000000000000
--- a/pkgs/data/icons/beauty-line-icon-theme/default.nix
+++ /dev/null
@@ -1,63 +0,0 @@
-{
-  lib,
-  stdenvNoCC,
-  fetchFromGitLab,
-  breeze-icons,
-  gtk3,
-  gnome-icon-theme,
-  hicolor-icon-theme,
-  mint-x-icons,
-  pantheon,
-  jdupes,
-}:
-
-stdenvNoCC.mkDerivation rec {
-  pname = "BeautyLine";
-  version = "2.4";
-
-  src = fetchFromGitLab {
-    owner = "garuda-linux";
-    repo = "themes-and-settings/artwork/beautyline";
-    rev = "0df6f5df71c19496f9a873f8a52fbb5e84e95b12";
-    hash = "sha256-SsYW4H1qam7kQJ3E4/vHJJOv2E4Pdk3itGncWa6YTqw=";
-  };
-
-  nativeBuildInputs = [
-    jdupes
-    gtk3
-  ];
-
-  # ubuntu-mono is also required but missing in ubuntu-themes (please add it if it is packaged at some point)
-  propagatedBuildInputs = [
-    breeze-icons
-    gnome-icon-theme
-    hicolor-icon-theme
-    mint-x-icons
-    pantheon.elementary-icon-theme
-  ];
-
-  dontDropIconThemeCache = true;
-
-  dontPatchELF = true;
-  dontRewriteSymlinks = true;
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out/share/icons/${pname}
-    cp -r * $out/share/icons/${pname}/
-    gtk-update-icon-cache $out/share/icons/${pname}
-
-    jdupes --link-soft --recurse $out/share
-
-    runHook postInstall
-  '';
-
-  meta = with lib; {
-    description = "BeautyLine icon theme";
-    homepage = "https://www.gnome-look.org/p/1425426/";
-    platforms = platforms.linux;
-    license = [ licenses.publicDomain ];
-    maintainers = with maintainers; [ lwb-2021 ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ecfd17534928..0aec23c18a1f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1707,10 +1707,6 @@ with pkgs;
 
   bat-extras = recurseIntoAttrs (lib.makeScope newScope (import ../tools/misc/bat-extras));
 
-  beauty-line-icon-theme = callPackage ../data/icons/beauty-line-icon-theme {
-    inherit (plasma5Packages) breeze-icons;
-  };
-
   beautysh = with python3.pkgs; toPythonApplication beautysh;
 
   inherit (callPackages ../misc/logging/beats/7.x.nix { })
