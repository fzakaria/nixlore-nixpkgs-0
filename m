From: =?utf-8?q?Kry=C5=A1tof_Baksa?= <git@baksa.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.kde-material-you-colors: move to pkgs/by-name
Date: Wed, 28 Oct 2026 19:57:05 +0000
Message-ID: <580213.patch.f30f17632d15@nixpkgs.nixlore.dev>
In-Reply-To: <580213@nixpkgs.nixlore.dev>
References: <580213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580213/commits/f30f17632d1572e999f6160c853f4639bb3b7ae4
X-GitHub-Login: Golbinex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../kd/kde-material-you-colors/package.nix    | 40 ++++++++++++++++
 .../kde-material-you-colors/default.nix       | 48 -------------------
 pkgs/top-level/python-packages.nix            |  2 -
 3 files changed, 40 insertions(+), 50 deletions(-)
 create mode 100644 pkgs/by-name/kd/kde-material-you-colors/package.nix
 delete mode 100644 pkgs/development/python-modules/kde-material-you-colors/default.nix

diff --git a/pkgs/by-name/kd/kde-material-you-colors/package.nix b/pkgs/by-name/kd/kde-material-you-colors/package.nix
new file mode 100644
index 000000000000..e92312593ea2
--- /dev/null
+++ b/pkgs/by-name/kd/kde-material-you-colors/package.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  fetchFromGitHub,
+  python3,
+}:
+
+python3.pkgs.buildPythonPackage (finalAttrs: {
+  pname = "kde-material-you-colors";
+  version = "2.2.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "luisbocanegra";
+    repo = "kde-material-you-colors";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-sN7u3jePevJnTHhQL6eAYKU2AD2QNW7VYuEHLN5RsK8=";
+  };
+
+  build-system = with python3.pkgs; [ setuptools ];
+  dependencies = with python3.pkgs; [
+    dbus-python
+    numpy
+    pillow
+    materialyoucolor
+    python-magic
+    pywal16
+  ];
+
+  pythonImportsCheck = [ "kde_material_you_colors" ];
+
+  doCheck = false; # no unittests, and would require KDE desktop environment
+
+  meta = {
+    homepage = "https://store.kde.org/p/2136963";
+    description = "Automatic color scheme generator from your wallpaper for KDE Plasma powered by Material You";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ issai ];
+    mainProgram = "kde-material-you-colors";
+  };
+})
diff --git a/pkgs/development/python-modules/kde-material-you-colors/default.nix b/pkgs/development/python-modules/kde-material-you-colors/default.nix
deleted file mode 100644
index 9caf8df9b57a..000000000000
--- a/pkgs/development/python-modules/kde-material-you-colors/default.nix
+++ /dev/null
@@ -1,48 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  setuptools,
-
-  dbus-python,
-  numpy,
-  pillow,
-  materialyoucolor,
-  python-magic,
-  pywal16,
-}:
-
-buildPythonPackage (finalAttrs: {
-  pname = "kde-material-you-colors";
-  version = "2.2.0";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "luisbocanegra";
-    repo = "kde-material-you-colors";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-sN7u3jePevJnTHhQL6eAYKU2AD2QNW7VYuEHLN5RsK8=";
-  };
-
-  build-system = [ setuptools ];
-  dependencies = [
-    dbus-python
-    numpy
-    pillow
-    materialyoucolor
-    python-magic
-    pywal16
-  ];
-
-  pythonImportsCheck = [ "kde_material_you_colors" ];
-
-  doCheck = false; # no unittests, and would require KDE desktop environment
-
-  meta = {
-    homepage = "https://store.kde.org/p/2136963";
-    description = "Automatic color scheme generator from your wallpaper for KDE Plasma powered by Material You";
-    license = lib.licenses.gpl3Only;
-    maintainers = with lib.maintainers; [ issai ];
-    mainProgram = "kde-material-you-colors";
-  };
-})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index fae408a16c86..2878f2a43922 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9212,8 +9212,6 @@ self: super: with self; {
 
   kconfiglib = callPackage ../development/python-modules/kconfiglib { };
 
-  kde-material-you-colors = callPackage ../development/python-modules/kde-material-you-colors { };
-
   kdl-py = callPackage ../development/python-modules/kdl-py { };
 
   keba-kecontact = callPackage ../development/python-modules/keba-kecontact { };
