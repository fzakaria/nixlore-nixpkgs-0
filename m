From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zafiro-icons: migrate to by-name and switch to libsForQt5
Date: Tue, 29 Jul 2025 14:58:57 +0000
Message-ID: <429383.patch.70f70049999d@nixpkgs.nixlore.dev>
In-Reply-To: <429383@nixpkgs.nixlore.dev>
References: <429383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429383/commits/70f70049999dced622574b89aaf6f9abd920d75e
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/za/zafiro-icons/package.nix | 77 ++++++++++++++++++++++++
 pkgs/data/icons/zafiro-icons/default.nix | 77 ------------------------
 pkgs/top-level/all-packages.nix          |  4 --
 3 files changed, 77 insertions(+), 81 deletions(-)
 create mode 100644 pkgs/by-name/za/zafiro-icons/package.nix
 delete mode 100644 pkgs/data/icons/zafiro-icons/default.nix

diff --git a/pkgs/by-name/za/zafiro-icons/package.nix b/pkgs/by-name/za/zafiro-icons/package.nix
new file mode 100644
index 000000000000..27147a4c3c8c
--- /dev/null
+++ b/pkgs/by-name/za/zafiro-icons/package.nix
@@ -0,0 +1,77 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+  gtk3,
+  libsForQt5,
+  gnome-icon-theme,
+  numix-icon-theme,
+  numix-icon-theme-circle,
+  hicolor-icon-theme,
+  jdupes,
+  gitUpdater,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "zafiro-icons";
+  version = "1.3";
+
+  src = fetchFromGitHub {
+    owner = "zayronxio";
+    repo = "zafiro-icons";
+    tag = finalAttrs.version;
+    hash = "sha256-IbFnlUOSADYMNMfvRuRPndxcQbnV12BqMDb9bJRjnoU=";
+  };
+
+  nativeBuildInputs = [
+    gtk3
+    jdupes
+  ];
+
+  propagatedBuildInputs = [
+    libsForQt5.breeze-icons
+    gnome-icon-theme
+    numix-icon-theme
+    numix-icon-theme-circle
+    hicolor-icon-theme
+    # still missing parent icon themes: Surfn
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
+    mkdir -p $out/share/icons
+
+    for theme in Dark Light; do
+      cp -a $theme $out/share/icons/Zafiro-icons-$theme
+
+      # remove unneeded files
+      rm $out/share/icons/Zafiro-icons-$theme/_config.yml
+
+      # remove files with non-ascii characters in name
+      # https://github.com/zayronxio/Zafiro-icons/issues/111
+      rm $out/share/icons/Zafiro-icons-$theme/apps/scalable/βTORRENT.svg
+
+      gtk-update-icon-cache $out/share/icons/Zafiro-icons-$theme
+    done
+
+    jdupes --link-soft --recurse $out/share
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = gitUpdater { };
+
+  meta = {
+    description = "Icon pack flat with light colors";
+    homepage = "https://github.com/zayronxio/Zafiro-icons";
+    license = lib.licenses.gpl3;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ romildo ];
+  };
+})
diff --git a/pkgs/data/icons/zafiro-icons/default.nix b/pkgs/data/icons/zafiro-icons/default.nix
deleted file mode 100644
index 44858afeb9e3..000000000000
--- a/pkgs/data/icons/zafiro-icons/default.nix
+++ /dev/null
@@ -1,77 +0,0 @@
-{
-  lib,
-  stdenvNoCC,
-  fetchFromGitHub,
-  gtk3,
-  breeze-icons,
-  gnome-icon-theme,
-  numix-icon-theme,
-  numix-icon-theme-circle,
-  hicolor-icon-theme,
-  jdupes,
-  gitUpdater,
-}:
-
-stdenvNoCC.mkDerivation rec {
-  pname = "zafiro-icons";
-  version = "1.3";
-
-  src = fetchFromGitHub {
-    owner = "zayronxio";
-    repo = pname;
-    rev = version;
-    sha256 = "sha256-IbFnlUOSADYMNMfvRuRPndxcQbnV12BqMDb9bJRjnoU=";
-  };
-
-  nativeBuildInputs = [
-    gtk3
-    jdupes
-  ];
-
-  propagatedBuildInputs = [
-    breeze-icons
-    gnome-icon-theme
-    numix-icon-theme
-    numix-icon-theme-circle
-    hicolor-icon-theme
-    # still missing parent icon themes: Surfn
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
-    mkdir -p $out/share/icons
-
-    for theme in Dark Light; do
-      cp -a $theme $out/share/icons/Zafiro-icons-$theme
-
-      # remove unneeded files
-      rm $out/share/icons/Zafiro-icons-$theme/_config.yml
-
-      # remove files with non-ascii characters in name
-      # https://github.com/zayronxio/Zafiro-icons/issues/111
-      rm $out/share/icons/Zafiro-icons-$theme/apps/scalable/βTORRENT.svg
-
-      gtk-update-icon-cache $out/share/icons/Zafiro-icons-$theme
-    done
-
-    jdupes --link-soft --recurse $out/share
-
-    runHook postInstall
-  '';
-
-  passthru.updateScript = gitUpdater { };
-
-  meta = with lib; {
-    description = "Icon pack flat with light colors";
-    homepage = "https://github.com/zayronxio/Zafiro-icons";
-    license = with licenses; [ gpl3 ];
-    platforms = platforms.linux;
-    maintainers = with maintainers; [ romildo ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6f4de0910ec4..900f4a33fedd 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11637,10 +11637,6 @@ with pkgs;
 
   xlsx2csv = with python3Packages; toPythonApplication xlsx2csv;
 
-  zafiro-icons = callPackage ../data/icons/zafiro-icons {
-    inherit (plasma5Packages) breeze-icons;
-  };
-
   zeal-qt5 = libsForQt5.callPackage ../data/documentation/zeal { };
   zeal = zeal-qt5;
   zeal-qt6 = qt6Packages.callPackage ../data/documentation/zeal {
