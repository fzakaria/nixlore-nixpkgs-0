From: "tincotema" <tincotema@tincotema.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] python3Packages.pluto: init at 3.4.5
Date: Fri, 31 Jul 2026 06:34:48 +0000
Message-ID: <547650.patch.5e0f62d512fc@nixpkgs.nixlore.dev>
In-Reply-To: <547650@nixpkgs.nixlore.dev>
References: <547650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547650/commits/5e0f62d512fc23834d7181764016ad9c0048d38f
X-GitHub-Login: tincotema
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pluto/default.nix          | 69 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 71 insertions(+)
 create mode 100644 pkgs/development/python-modules/pluto/default.nix

diff --git a/pkgs/development/python-modules/pluto/default.nix b/pkgs/development/python-modules/pluto/default.nix
new file mode 100644
index 000000000000..f65d645017c6
--- /dev/null
+++ b/pkgs/development/python-modules/pluto/default.nix
@@ -0,0 +1,69 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchgit,
+  setuptools,
+  setuptools-scm,
+  pyqt5,
+  qt5,
+  zapf,
+  pytango,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "pluto";
+  version = "3.4.5";
+  pyproject = true;
+
+  src = fetchgit {
+    url = "https://forge.frm2.tum.de/review/mlz/pils/pluto";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-+H9ubjLpepCVF/rgSTuZfm1pjWjHUvYBc9mKHgL3I1Y=";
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
+  # wraps $out/bin/pluto with QT_PLUGIN_PATH etc. so it can find the
+  # "wayland"/"xcb" platform plugins at runtime - without this you get
+  # `qt.qpa.plugin: Could not find the Qt platform plugin` and a crash.
+  nativeBuildInputs = [
+    qt5.wrapQtAppsHook
+  ];
+
+  # wrapQTAppsHook seems to not find the python script.
+  # Thus the manual preFixup step
+  # https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/qt.section.md
+  dontWrapQtApps = true;
+  preFixup = ''
+    wrapQtApp "$out/bin/pluto"
+  '';
+
+  dependencies = [
+    pytango
+    zapf
+    pyqt5
+  ];
+
+  pythonImportsCheck = [ "pluto" ];
+
+  meta = {
+    description = "PLC debug tool";
+    homepage = "https://forge.frm2.tum.de/review/plugins/gitiles/mlz/pils/pluto";
+    license = lib.licenses.gpl2Plus;
+    platforms = lib.platforms.linux;
+    mainProgram = "pluto";
+    maintainers = with lib.maintainers; [ tincotema ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 90ff2336f4ac..1d64eb064be3 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13397,6 +13397,8 @@ self: super: with self; {
 
   pluthon = callPackage ../development/python-modules/pluthon { };
 
+  pluto = callPackage ../development/python-modules/pluto { };
+
   plux = callPackage ../development/python-modules/plux { };
 
   ply = callPackage ../development/python-modules/ply { };
