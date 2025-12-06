From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/16] papirus-maia-icon-theme: move to by-name/
Date: Sat, 06 Dec 2025 02:25:33 +0000
Message-ID: <468303.patch.539ad4465fd6@nixpkgs.nixlore.dev>
In-Reply-To: <468303@nixpkgs.nixlore.dev>
References: <468303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468303/commits/539ad4465fd6e9100851b33c0c36a0d12f16c18f
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pa/papirus-maia-icon-theme/package.nix    | 57 +++++++++++++++++++
 .../icons/papirus-maia-icon-theme/default.nix | 57 -------------------
 pkgs/top-level/all-packages.nix               |  4 --
 3 files changed, 57 insertions(+), 61 deletions(-)
 create mode 100644 pkgs/by-name/pa/papirus-maia-icon-theme/package.nix
 delete mode 100644 pkgs/data/icons/papirus-maia-icon-theme/default.nix

diff --git a/pkgs/by-name/pa/papirus-maia-icon-theme/package.nix b/pkgs/by-name/pa/papirus-maia-icon-theme/package.nix
new file mode 100644
index 000000000000..09d47a182a21
--- /dev/null
+++ b/pkgs/by-name/pa/papirus-maia-icon-theme/package.nix
@@ -0,0 +1,57 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  gtk3,
+  gnome-icon-theme,
+  papirus-icon-theme,
+  hicolor-icon-theme,
+  libsForQt5,
+}:
+
+stdenv.mkDerivation {
+  pname = "papirus-maia-icon-theme";
+  version = "2019-07-26";
+
+  src = fetchFromGitHub {
+    owner = "Ste74";
+    repo = "papirus-maia-icon-theme";
+    rev = "90d47c817cc0edeed8b5a90335e669948ff4a116";
+    sha256 = "0d6lvdg5nw5wfaq8lxszcws174vg12ywkrqzn6czimhmhp48jf5p";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    gtk3
+  ];
+
+  propagatedBuildInputs = [
+    libsForQt5.breeze-icons
+    gnome-icon-theme
+    papirus-icon-theme
+    hicolor-icon-theme
+  ];
+
+  dontDropIconThemeCache = true;
+
+  dontWrapQtApps = true;
+
+  postPatch = ''
+    substituteInPlace CMakeLists.txt --replace /usr "$out"
+  '';
+
+  postInstall = ''
+    for theme in $out/share/icons/*; do
+      gtk-update-icon-cache $theme
+    done
+  '';
+
+  meta = {
+    description = "Manjaro variation of Papirus icon theme";
+    homepage = "https://github.com/Ste74/papirus-maia-icon-theme";
+    license = lib.licenses.lgpl3;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ romildo ];
+  };
+}
diff --git a/pkgs/data/icons/papirus-maia-icon-theme/default.nix b/pkgs/data/icons/papirus-maia-icon-theme/default.nix
deleted file mode 100644
index 3d68f98572f5..000000000000
--- a/pkgs/data/icons/papirus-maia-icon-theme/default.nix
+++ /dev/null
@@ -1,57 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  cmake,
-  gtk3,
-  breeze-icons,
-  gnome-icon-theme,
-  papirus-icon-theme,
-  hicolor-icon-theme,
-}:
-
-stdenv.mkDerivation {
-  pname = "papirus-maia-icon-theme";
-  version = "2019-07-26";
-
-  src = fetchFromGitHub {
-    owner = "Ste74";
-    repo = "papirus-maia-icon-theme";
-    rev = "90d47c817cc0edeed8b5a90335e669948ff4a116";
-    sha256 = "0d6lvdg5nw5wfaq8lxszcws174vg12ywkrqzn6czimhmhp48jf5p";
-  };
-
-  nativeBuildInputs = [
-    cmake
-    gtk3
-  ];
-
-  propagatedBuildInputs = [
-    breeze-icons
-    gnome-icon-theme
-    papirus-icon-theme
-    hicolor-icon-theme
-  ];
-
-  dontDropIconThemeCache = true;
-
-  dontWrapQtApps = true;
-
-  postPatch = ''
-    substituteInPlace CMakeLists.txt --replace /usr "$out"
-  '';
-
-  postInstall = ''
-    for theme in $out/share/icons/*; do
-      gtk-update-icon-cache $theme
-    done
-  '';
-
-  meta = {
-    description = "Manjaro variation of Papirus icon theme";
-    homepage = "https://github.com/Ste74/papirus-maia-icon-theme";
-    license = lib.licenses.lgpl3;
-    platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ romildo ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e699afd9cdba..12e579569a43 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10451,10 +10451,6 @@ with pkgs;
 
   openmoji-black = callPackage ../data/fonts/openmoji { fontFormats = [ "glyf" ]; };
 
-  papirus-maia-icon-theme = callPackage ../data/icons/papirus-maia-icon-theme {
-    inherit (plasma5Packages) breeze-icons;
-  };
-
   papis = with python3Packages; toPythonApplication papis;
 
   polychromatic = qt6Packages.callPackage ../applications/misc/polychromatic { };
