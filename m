From: "magicquark" <198001825+magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/17] qnotero: migrate to pkgs/by-name
Date: Wed, 29 Oct 2025 03:12:03 +0000
Message-ID: <456661.patch.4f99d10510bf@nixpkgs.nixlore.dev>
In-Reply-To: <456661@nixpkgs.nixlore.dev>
References: <456661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456661/commits/4f99d10510bf1244ceec2cbd1b98b9d53b96ce97
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/office/qnotero/default.nix | 63 --------------------
 pkgs/by-name/qn/qnotero/package.nix          | 63 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix              |  2 -
 3 files changed, 63 insertions(+), 65 deletions(-)
 delete mode 100644 pkgs/applications/office/qnotero/default.nix
 create mode 100644 pkgs/by-name/qn/qnotero/package.nix

diff --git a/pkgs/applications/office/qnotero/default.nix b/pkgs/applications/office/qnotero/default.nix
deleted file mode 100644
index 2db93f97da52..000000000000
--- a/pkgs/applications/office/qnotero/default.nix
+++ /dev/null
@@ -1,63 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  python3Packages,
-  wrapQtAppsHook,
-}:
-
-python3Packages.buildPythonPackage rec {
-  pname = "qnotero";
-
-  version = "2.3.1";
-  format = "setuptools";
-
-  src = fetchFromGitHub {
-    owner = "ealbiter";
-    repo = "qnotero";
-    tag = "v${version}";
-    sha256 = "sha256-Rym7neluRbYCpuezRQyLc6gSl3xbVR9fvhOxxW5+Nzo=";
-  };
-
-  propagatedBuildInputs = [
-    python3Packages.pyqt5
-    wrapQtAppsHook
-  ];
-
-  patchPhase = ''
-    substituteInPlace ./setup.py \
-      --replace "/usr/share" "usr/share"
-
-    substituteInPlace ./libqnotero/_themes/light.py \
-       --replace "/usr/share" "$out/usr/share"
-  '';
-
-  preFixup = ''
-    wrapQtApp "$out"/bin/qnotero
-  '';
-
-  postInstall = ''
-    mkdir $out/share
-    mv $out/usr/share/applications $out/share/applications
-
-    substituteInPlace $out/share/applications/qnotero.desktop \
-      --replace "Icon=/usr/share/qnotero/resources/light/qnotero.png" "Icon=qnotero"
-
-    mkdir -p $out/share/icons/hicolor/64x64/apps
-    ln -s $out/usr/share/qnotero/resources/light/qnotero.png \
-      $out/share/icons/hicolor/64x64/apps/qnotero.png
-  '';
-
-  # no tests executed
-  doCheck = false;
-
-  meta = {
-    description = "Quick access to Zotero references";
-    mainProgram = "qnotero";
-    homepage = "https://www.cogsci.nl/software/qnotero";
-    license = lib.licenses.gpl2;
-    platforms = lib.platforms.unix;
-    broken = stdenv.hostPlatform.isDarwin; # Build fails even after adding cx-freeze to `buildInputs`
-    maintainers = [ lib.maintainers.nico202 ];
-  };
-}
diff --git a/pkgs/by-name/qn/qnotero/package.nix b/pkgs/by-name/qn/qnotero/package.nix
new file mode 100644
index 000000000000..65a00daf6cba
--- /dev/null
+++ b/pkgs/by-name/qn/qnotero/package.nix
@@ -0,0 +1,63 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  python3Packages,
+  libsForQt5,
+}:
+
+python3Packages.buildPythonPackage rec {
+  pname = "qnotero";
+
+  version = "2.3.1";
+  format = "setuptools";
+
+  src = fetchFromGitHub {
+    owner = "ealbiter";
+    repo = "qnotero";
+    tag = "v${version}";
+    sha256 = "sha256-Rym7neluRbYCpuezRQyLc6gSl3xbVR9fvhOxxW5+Nzo=";
+  };
+
+  propagatedBuildInputs = [
+    python3Packages.pyqt5
+    libsForQt5.wrapQtAppsHook
+  ];
+
+  patchPhase = ''
+    substituteInPlace ./setup.py \
+      --replace "/usr/share" "usr/share"
+
+    substituteInPlace ./libqnotero/_themes/light.py \
+       --replace "/usr/share" "$out/usr/share"
+  '';
+
+  preFixup = ''
+    wrapQtApp "$out"/bin/qnotero
+  '';
+
+  postInstall = ''
+    mkdir $out/share
+    mv $out/usr/share/applications $out/share/applications
+
+    substituteInPlace $out/share/applications/qnotero.desktop \
+      --replace "Icon=/usr/share/qnotero/resources/light/qnotero.png" "Icon=qnotero"
+
+    mkdir -p $out/share/icons/hicolor/64x64/apps
+    ln -s $out/usr/share/qnotero/resources/light/qnotero.png \
+      $out/share/icons/hicolor/64x64/apps/qnotero.png
+  '';
+
+  # no tests executed
+  doCheck = false;
+
+  meta = {
+    description = "Quick access to Zotero references";
+    mainProgram = "qnotero";
+    homepage = "https://www.cogsci.nl/software/qnotero";
+    license = lib.licenses.gpl2;
+    platforms = lib.platforms.unix;
+    broken = stdenv.hostPlatform.isDarwin; # Build fails even after adding cx-freeze to `buildInputs`
+    maintainers = [ lib.maintainers.nico202 ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6c4b22d8addc..5f4ea5b8818b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12116,8 +12116,6 @@ with pkgs;
   qmplay2-qt5 = qmplay2.override { qtVersion = "5"; };
   qmplay2-qt6 = qmplay2.override { qtVersion = "6"; };
 
-  qnotero = libsForQt5.callPackage ../applications/office/qnotero { };
-
   qsstv = qt5.callPackage ../applications/radio/qsstv { };
 
   qsyncthingtray = libsForQt5.callPackage ../applications/misc/qsyncthingtray { };
