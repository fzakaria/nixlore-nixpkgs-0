From: "Connor Nelson" <Connor@ConnorNelson.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/18] python3Packages.pyqodeng-angr: rename to pyqodeng, update to 0.0.14
Date: Thu, 20 Aug 2026 23:03:04 +0000
Message-ID: <554851.patch.f89a1c4ca294@nixpkgs.nixlore.dev>
In-Reply-To: <554851@nixpkgs.nixlore.dev>
References: <554851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554851/commits/f89a1c4ca294716de402ec73a198377aa7b16d81
X-GitHub-Login: ConnorNelson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Follow the current upstream package name and versioning. Keep an alias for the old Nix attribute.

https://github.com/angr/pyqodeng

Assisted-by: OpenAI Codex (GPT-6)
---
 .../python-modules/pyqodeng-angr/default.nix  | 58 -------------------
 .../python-modules/pyqodeng/default.nix       | 45 ++++++++++++++
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 +-
 4 files changed, 47 insertions(+), 59 deletions(-)
 delete mode 100644 pkgs/development/python-modules/pyqodeng-angr/default.nix
 create mode 100644 pkgs/development/python-modules/pyqodeng/default.nix

diff --git a/pkgs/development/python-modules/pyqodeng-angr/default.nix b/pkgs/development/python-modules/pyqodeng-angr/default.nix
deleted file mode 100644
index 9c32a3014afe..000000000000
--- a/pkgs/development/python-modules/pyqodeng-angr/default.nix
+++ /dev/null
@@ -1,58 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  future,
-  pygments,
-  pyside6,
-  pytestCheckHook,
-  pytest-xdist,
-  qtpy,
-  setuptools,
-}:
-
-buildPythonPackage rec {
-  pname = "pyqodeng-angr";
-  version = "2.11.0";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "angr";
-    repo = "pyqodeng";
-    tag = version;
-    hash = "sha256-mRwZaQ9jLQrLZYMpAjmgcHTBuY2agbX5XEjASjcSBhc=";
-  };
-
-  postPatch = ''
-    substituteInPlace setup.py \
-      --replace-quiet 'PySide6-Essentials' 'PySide6'
-  '';
-
-  build-system = [ setuptools ];
-
-  dependencies = [
-    pygments
-    future
-    qtpy
-    pyside6
-  ];
-
-  # Tests appear to be broken with pyside6
-  doCheck = false;
-
-  nativeCheckInputs = [
-    pytest-xdist
-    pytestCheckHook
-    pyside6
-  ];
-
-  pythonImportsCheck = [ "pyqodeng" ];
-
-  meta = {
-    description = "Angr's fork of pyQode.core, used as part of angr management";
-    homepage = "https://github.com/angr/pyqodeng";
-    changelog = "https://github.com/angr/pyqodeng/blob/${src.tag}/CHANGELOG.rst";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ scoder12 ];
-  };
-}
diff --git a/pkgs/development/python-modules/pyqodeng/default.nix b/pkgs/development/python-modules/pyqodeng/default.nix
new file mode 100644
index 000000000000..b053872337e6
--- /dev/null
+++ b/pkgs/development/python-modules/pyqodeng/default.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pygments,
+  pyside6,
+  qtpy,
+  setuptools,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "pyqodeng";
+  version = "0.0.14";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "angr";
+    repo = "pyqodeng";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-6EayPtWUd4Mruu6KbHVL3o3PUIZPfIxHqDr77o1+wjU=";
+  };
+
+  pythonRemoveDeps = [ "PySide6-Essentials" ];
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    pygments
+    pyside6
+    qtpy
+  ];
+
+  pythonImportsCheck = [ "pyqodeng" ];
+
+  meta = {
+    description = "PyQt/PySide source code editor widget used by angr-management";
+    homepage = "https://github.com/angr/pyqodeng";
+    changelog = "https://github.com/angr/pyqodeng/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      connornelson
+      scoder12
+    ];
+  };
+})
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index b486f8141f1b..e374d3750af9 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -578,6 +578,7 @@ mapAliases {
   pyownet = throw "pyownet was removed because Home Assistant switched to aio-ownet"; # added 2025-10-31
   pypcap = throw "pypcap has been removed because it is broken and unmaintained upstream."; # added 2025-06-18
   pyqldb = throw "pyqldb has been removed, because the underlying service is reaching end of support"; # added 2025-07-30
+  pyqodeng-angr = warnAlias "'pyqodeng-angr' has been renamed to 'pyqodeng'" pyqodeng; # Added 2026-08-20
   pyqt3d = throw "'pyqt3d' has been removed because it was unmaintained upstream and broken"; # added 2026-10-12
   pyqt5-stubs = throw "'pyqt5-stubs' has been removed as it was unused and depended on vulnerable qt5 webengine"; # Added 2026-01-15
   pyqt5-webkit = throw "'pyqt5-webkit' has been removed as it depended on insecure&unmaintained qtwebkit"; # Added 2026-04-26
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 1643dbcb19c4..6a8f34c5257d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -15989,7 +15989,7 @@ self: super: with self; {
 
   pypytools = callPackage ../development/python-modules/pypytools { };
 
-  pyqodeng-angr = callPackage ../development/python-modules/pyqodeng-angr { };
+  pyqodeng = callPackage ../development/python-modules/pyqodeng { };
 
   pyqrcode = callPackage ../development/python-modules/pyqrcode { };
 
