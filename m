From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kora-icon-theme: migrate to by-name
Date: Sun, 27 Jul 2025 14:48:00 +0000
Message-ID: <428855.patch.f882afff2c68@nixpkgs.nixlore.dev>
In-Reply-To: <428855@nixpkgs.nixlore.dev>
References: <428855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428855/commits/f882afff2c68092ac29f1b953fb24bf88a8e3cb0
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

kora-icon-theme: refactor package definitions

kora-icon-theme: switch to kdePackages
---
 pkgs/by-name/ko/kora-icon-theme/package.nix | 60 +++++++++++++++++++++
 pkgs/data/icons/kora-icon-theme/default.nix | 60 ---------------------
 pkgs/top-level/all-packages.nix             |  4 --
 3 files changed, 60 insertions(+), 64 deletions(-)
 create mode 100644 pkgs/by-name/ko/kora-icon-theme/package.nix
 delete mode 100644 pkgs/data/icons/kora-icon-theme/default.nix

diff --git a/pkgs/by-name/ko/kora-icon-theme/package.nix b/pkgs/by-name/ko/kora-icon-theme/package.nix
new file mode 100644
index 000000000000..5996ec27e1e1
--- /dev/null
+++ b/pkgs/by-name/ko/kora-icon-theme/package.nix
@@ -0,0 +1,60 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+  gtk3,
+  adwaita-icon-theme,
+  kdePackages,
+  hicolor-icon-theme,
+  gitUpdater,
+}:
+
+stdenvNoCC.mkDerivation rec {
+  pname = "kora-icon-theme";
+  version = "1.6.5";
+
+  src = fetchFromGitHub {
+    owner = "bikass";
+    repo = "kora";
+    tag = "v${version}";
+    hash = "sha256-Oralfx5MzCzkx+c+zwtFp8q83oKrNINd/PmVeugNKGo=";
+  };
+
+  nativeBuildInputs = [
+    gtk3
+  ];
+
+  propagatedBuildInputs = [
+    adwaita-icon-theme
+    kdePackages.breeze-icons
+    hicolor-icon-theme
+  ];
+
+  dontDropIconThemeCache = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/share/icons
+    cp -a kora* $out/share/icons/
+    rm $out/share/icons/kora*/create-new-icon-theme.cache.sh
+
+    for theme in $out/share/icons/*; do
+      gtk-update-icon-cache -f $theme
+    done
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = gitUpdater {
+    rev-prefix = "v";
+  };
+
+  meta = {
+    description = "SVG icon theme in four variants";
+    homepage = "https://github.com/bikass/kora";
+    license = lib.licenses.gpl3Plus;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ romildo ];
+  };
+}
diff --git a/pkgs/data/icons/kora-icon-theme/default.nix b/pkgs/data/icons/kora-icon-theme/default.nix
deleted file mode 100644
index bb32bda29cf4..000000000000
--- a/pkgs/data/icons/kora-icon-theme/default.nix
+++ /dev/null
@@ -1,60 +0,0 @@
-{
-  lib,
-  stdenvNoCC,
-  fetchFromGitHub,
-  gtk3,
-  adwaita-icon-theme,
-  breeze-icons,
-  hicolor-icon-theme,
-  gitUpdater,
-}:
-
-stdenvNoCC.mkDerivation rec {
-  pname = "kora-icon-theme";
-  version = "1.6.5";
-
-  src = fetchFromGitHub {
-    owner = "bikass";
-    repo = "kora";
-    rev = "v${version}";
-    sha256 = "sha256-Oralfx5MzCzkx+c+zwtFp8q83oKrNINd/PmVeugNKGo=";
-  };
-
-  nativeBuildInputs = [
-    gtk3
-  ];
-
-  propagatedBuildInputs = [
-    adwaita-icon-theme
-    breeze-icons
-    hicolor-icon-theme
-  ];
-
-  dontDropIconThemeCache = true;
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out/share/icons
-    cp -a kora* $out/share/icons/
-    rm $out/share/icons/kora*/create-new-icon-theme.cache.sh
-
-    for theme in $out/share/icons/*; do
-      gtk-update-icon-cache -f $theme
-    done
-
-    runHook postInstall
-  '';
-
-  passthru.updateScript = gitUpdater {
-    rev-prefix = "v";
-  };
-
-  meta = with lib; {
-    description = "SVG icon theme in four variants";
-    homepage = "https://github.com/bikass/kora";
-    license = with licenses; [ gpl3Only ];
-    platforms = platforms.linux;
-    maintainers = with maintainers; [ romildo ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 15b7b79653f4..e162e6bb35ae 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11483,10 +11483,6 @@ with pkgs;
     kdePackages.callPackage ../data/themes/kwin-decorations/kde-rounded-corners
       { };
 
-  kora-icon-theme = callPackage ../data/icons/kora-icon-theme {
-    inherit (libsForQt5.kdeFrameworks) breeze-icons;
-  };
-
   la-capitaine-icon-theme = callPackage ../data/icons/la-capitaine-icon-theme {
     inherit (plasma5Packages) breeze-icons;
     inherit (pantheon) elementary-icon-theme;
