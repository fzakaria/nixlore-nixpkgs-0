From: "tincotema" <tincotema@tincotema.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] python3Packages.quango: init at 3.3.8
Date: Fri, 31 Jul 2026 06:34:47 +0000
Message-ID: <547650.patch.671ec350af06@nixpkgs.nixlore.dev>
In-Reply-To: <547650@nixpkgs.nixlore.dev>
References: <547650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547650/commits/671ec350af06776948b0e6abe8c9522a34896d21
X-GitHub-Login: tincotema
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/quango/default.nix         | 76 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 78 insertions(+)
 create mode 100644 pkgs/development/python-modules/quango/default.nix

diff --git a/pkgs/development/python-modules/quango/default.nix b/pkgs/development/python-modules/quango/default.nix
new file mode 100644
index 000000000000..eb64439d8821
--- /dev/null
+++ b/pkgs/development/python-modules/quango/default.nix
@@ -0,0 +1,76 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchgit,
+  setuptools,
+  setuptools-scm,
+  numpy,
+  pyqt5,
+  qt5,
+  psutil,
+  pytango,
+  qtconsole,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "quango";
+  version = "3.3.8";
+  pyproject = true;
+
+  src = fetchgit {
+    url = "https://forge.frm2.tum.de/review/frm2/tango/apps/quango";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-0txeDVX8ohtZFoIm/5rAmdCz3JyNFIXr0X3E/1GN0G4=";
+  };
+
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
+
+  buildInputs = [
+    qt5.qtwayland
+  ];
+
+  # setuptools-scm normally derives the version from git tags/history, but
+  # fetchgit gives a shallow, tag-less checkout by default. Pin the version
+  # explicitly instead of also needing `leaveDotGit`/deepClone = true.
+  env.SETUPTOOLS_SCM_PRETEND_VERSION = finalAttrs.version;
+
+  nativeBuildInputs = [
+    qt5.wrapQtAppsHook
+  ];
+
+  # wrapQTAppsHook seems to not find the python script.
+  # Thus the manual preFixup step
+  # https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/qt.section.md
+  dontWrapQtApps = true;
+  preFixup = ''
+    wrapQtApp "$out/bin/quango"
+    wrapQtApp "$out/bin/quango-mlzgui"
+  '';
+
+  dependencies = [
+    numpy
+    pyqt5
+    psutil
+    pytango
+  ];
+
+  passthru.optional-dependencies = {
+    console = [
+      qtconsole
+    ];
+  };
+
+  pythonImportsCheck = [ "quango" ];
+
+  meta = {
+    description = "Nice generic user interface for Tango devices";
+    homepage = "https://forge.frm2.tum.de/review/plugins/gitiles/frm2/tango/apps/quango";
+    license = lib.licenses.gpl2Plus;
+    platforms = lib.platforms.linux;
+    mainProgram = "quango";
+    maintainers = with lib.maintainers; [ tincotema ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 120d7476f589..90ff2336f4ac 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -17297,6 +17297,8 @@ self: super: with self; {
 
   quandl = callPackage ../development/python-modules/quandl { };
 
+  quango = callPackage ../development/python-modules/quango { };
+
   quantile-forest = callPackage ../development/python-modules/quantile-forest { };
 
   quantile-python = callPackage ../development/python-modules/quantile-python { };
