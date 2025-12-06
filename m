From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/16] numix-icon-theme: move to by-name/
Date: Sat, 06 Dec 2025 02:25:38 +0000
Message-ID: <468303.patch.dbc73e5cded3@nixpkgs.nixlore.dev>
In-Reply-To: <468303@nixpkgs.nixlore.dev>
References: <468303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468303/commits/dbc73e5cded38bc249bca773c0ae85d607039e1c
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nu/numix-icon-theme/package.nix | 62 ++++++++++++++++++++
 pkgs/data/icons/numix-icon-theme/default.nix | 62 --------------------
 pkgs/top-level/all-packages.nix              |  4 --
 3 files changed, 62 insertions(+), 66 deletions(-)
 create mode 100644 pkgs/by-name/nu/numix-icon-theme/package.nix
 delete mode 100644 pkgs/data/icons/numix-icon-theme/default.nix

diff --git a/pkgs/by-name/nu/numix-icon-theme/package.nix b/pkgs/by-name/nu/numix-icon-theme/package.nix
new file mode 100644
index 000000000000..8438f544d88d
--- /dev/null
+++ b/pkgs/by-name/nu/numix-icon-theme/package.nix
@@ -0,0 +1,62 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+  gtk3,
+  adwaita-icon-theme,
+  gnome-icon-theme,
+  hicolor-icon-theme,
+  gitUpdater,
+  libsForQt5,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "numix-icon-theme";
+  version = "25.10.26";
+
+  src = fetchFromGitHub {
+    owner = "numixproject";
+    repo = "numix-icon-theme";
+    tag = finalAttrs.version;
+    hash = "sha256-YKR4dncq2uuX8CMJj/Zr/0pdl7gLC8VZGvb/HI1+Uwc=";
+  };
+
+  nativeBuildInputs = [
+    gtk3
+  ];
+
+  propagatedBuildInputs = [
+    adwaita-icon-theme
+    libsForQt5.breeze-icons
+    gnome-icon-theme
+    hicolor-icon-theme
+  ];
+
+  dontDropIconThemeCache = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    substituteInPlace Numix/index.theme --replace Breeze breeze
+
+    mkdir -p $out/share/icons
+    cp -a Numix{,-Light} $out/share/icons/
+
+    for theme in $out/share/icons/*; do
+      gtk-update-icon-cache $theme
+    done
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = gitUpdater { };
+
+  meta = {
+    description = "Numix icon theme";
+    homepage = "https://numixproject.github.io";
+    license = lib.licenses.gpl3Only;
+    # darwin cannot deal with file names differing only in case
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ romildo ];
+  };
+})
diff --git a/pkgs/data/icons/numix-icon-theme/default.nix b/pkgs/data/icons/numix-icon-theme/default.nix
deleted file mode 100644
index 907e51a6e5cf..000000000000
--- a/pkgs/data/icons/numix-icon-theme/default.nix
+++ /dev/null
@@ -1,62 +0,0 @@
-{
-  lib,
-  stdenvNoCC,
-  fetchFromGitHub,
-  gtk3,
-  adwaita-icon-theme,
-  breeze-icons,
-  gnome-icon-theme,
-  hicolor-icon-theme,
-  gitUpdater,
-}:
-
-stdenvNoCC.mkDerivation rec {
-  pname = "numix-icon-theme";
-  version = "25.10.26";
-
-  src = fetchFromGitHub {
-    owner = "numixproject";
-    repo = "numix-icon-theme";
-    rev = version;
-    sha256 = "sha256-YKR4dncq2uuX8CMJj/Zr/0pdl7gLC8VZGvb/HI1+Uwc=";
-  };
-
-  nativeBuildInputs = [
-    gtk3
-  ];
-
-  propagatedBuildInputs = [
-    adwaita-icon-theme
-    breeze-icons
-    gnome-icon-theme
-    hicolor-icon-theme
-  ];
-
-  dontDropIconThemeCache = true;
-
-  installPhase = ''
-    runHook preInstall
-
-    substituteInPlace Numix/index.theme --replace Breeze breeze
-
-    mkdir -p $out/share/icons
-    cp -a Numix{,-Light} $out/share/icons/
-
-    for theme in $out/share/icons/*; do
-      gtk-update-icon-cache $theme
-    done
-
-    runHook postInstall
-  '';
-
-  passthru.updateScript = gitUpdater { };
-
-  meta = with lib; {
-    description = "Numix icon theme";
-    homepage = "https://numixproject.github.io";
-    license = licenses.gpl3Only;
-    # darwin cannot deal with file names differing only in case
-    platforms = platforms.linux;
-    maintainers = with maintainers; [ romildo ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0aec23c18a1f..5b757354a103 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10433,10 +10433,6 @@ with pkgs;
     stdenv = gccStdenv;
   };
 
-  numix-icon-theme = callPackage ../data/icons/numix-icon-theme {
-    inherit (plasma5Packages) breeze-icons;
-  };
-
   openmoji-color = callPackage ../data/fonts/openmoji { fontFormats = [ "glyf_colr_0" ]; };
 
   openmoji-black = callPackage ../data/fonts/openmoji { fontFormats = [ "glyf" ]; };
