From: "Florian Franzen" <Florian.Franzen@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] unknown-horizons: init at 0-unstable-2026-09-30
Date: Mon, 28 Sep 2026 12:54:57 +0000
Message-ID: <567865.patch.2083862f1aae@nixpkgs.nixlore.dev>
In-Reply-To: <567865@nixpkgs.nixlore.dev>
References: <567865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567865/commits/2083862f1aaeb98581b2d603cf9ee842877b1c29
X-GitHub-Login: FlorianFranzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5)
---
 .../unknown-horizons/atlas-generation.patch   | 36 ++++++++++
 pkgs/by-name/un/unknown-horizons/package.nix  | 71 +++++++++++++++++++
 .../python-modules/fifengine/default.nix      |  4 +-
 3 files changed, 109 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/un/unknown-horizons/atlas-generation.patch
 create mode 100644 pkgs/by-name/un/unknown-horizons/package.nix

diff --git a/pkgs/by-name/un/unknown-horizons/atlas-generation.patch b/pkgs/by-name/un/unknown-horizons/atlas-generation.patch
new file mode 100644
index 000000000000..d58b180755d4
--- /dev/null
+++ b/pkgs/by-name/un/unknown-horizons/atlas-generation.patch
@@ -0,0 +1,36 @@
+Wait for the atlases, and install them.
+
+Submitted upstream: https://github.com/unknown-horizons/unknown-horizons/pull/2980
+
+diff --git a/setup.py b/setup.py
+index 5a8a8036b..b5d87be1b 100755
+--- a/setup.py
++++ b/setup.py
+@@ -152,7 +152,7 @@ class _build_i18n(distutils.cmd.Command):
+ 		import subprocess
+ 		horizons_path = os.path.dirname(horizons.__file__)
+ 		args = [sys.executable, os.path.join(horizons_path, 'engine', 'generate_atlases.py'), str(size)]
+-		process = subprocess.Popen(args)
++		subprocess.check_call(args)
+ 
+ 	def run(self):
+ 		"""
+@@ -233,6 +233,18 @@ class _build_i18n(distutils.cmd.Command):
+ 
+ 		self.generate_atlases(2048)
+ 
++		# data_files was collected by walking content/ when this file was
++		# imported, which happened before the atlases existed. Register them
++		# explicitly, or they are generated and then never installed.
++		# The generated files are the ones .gitignore lists.
++		share = os.path.join('share', 'unknown-horizons', 'content')
++		self.distribution.data_files.append(
++			(share, [os.path.join('content', name) for name in
++			         ('atlas.sql', 'actionsets.json', 'tilesets.json')]))
++		self.distribution.data_files.append(
++			(os.path.join(share, 'gfx', 'atlas'),
++			 sorted(glob.glob(os.path.join('content', 'gfx', 'atlas', '*.png')))))
++
+ 
+ build.sub_commands.append(('build_i18n', None))
+ 
diff --git a/pkgs/by-name/un/unknown-horizons/package.nix b/pkgs/by-name/un/unknown-horizons/package.nix
new file mode 100644
index 000000000000..d7b714015809
--- /dev/null
+++ b/pkgs/by-name/un/unknown-horizons/package.nix
@@ -0,0 +1,71 @@
+{
+  lib,
+  fetchFromGitHub,
+  python3Packages,
+  gettext,
+  intltool,
+  writableTmpDirAsHomeHook,
+}:
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "unknown-horizons";
+  # Last tagged release is from 2019 and predates the Python 3 fixes on master.
+  version = "0-unstable-2026-09-30";
+  pyproject = true;
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "unknown-horizons";
+    repo = "unknown-horizons";
+    rev = "702203736ef3bcf1884a2256a11152b2f372366c";
+    hash = "sha256-d7wDcvyUx6ybxqgJxOIhiAS5K37SOD+WaDWdF02xKZI=";
+  };
+
+  # Upstream bug, not a packaging workaround. Vendored rather than fetched:
+  # the pull request is still open, so the commit behind it may be rebased or
+  # garbage collected.
+  patches = [
+    # The atlases are generated without waiting, then never installed.
+    # https://github.com/unknown-horizons/unknown-horizons/pull/2980
+    ./atlas-generation.patch
+  ];
+
+  postPatch = ''
+    # The launcher searches hardcoded FHS paths for its content dir.
+    substituteInPlace run_uh.py \
+      --replace-fail "'/app/share'," "'${placeholder "out"}/share', '/app/share',"
+
+    # setup.py runs `git describe` for the version and falls back to this
+    # file. Only the shape matters; it has to parse as PEP 440.
+    echo -n "2019.1-0-g${builtins.substring 0 8 finalAttrs.src.rev}" > content/packages/gitversion.txt
+  '';
+
+  build-system = with python3Packages; [ setuptools ];
+
+  nativeBuildInputs = [
+    gettext
+    intltool
+    # Atlas generation writes to $HOME.
+    writableTmpDirAsHomeHook
+  ];
+
+  dependencies = with python3Packages; [
+    distro
+    fifengine
+    pillow
+    pyyaml
+  ];
+
+  # No test suite that runs without a display.
+  doCheck = false;
+
+  meta = {
+    description = "2D realtime strategy simulation with an emphasis on economy and city building";
+    homepage = "https://unknown-horizons.org/";
+    license = lib.licenses.gpl2Plus;
+    mainProgram = "unknown-horizons";
+    maintainers = with lib.maintainers; [ FlorianFranzen ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/development/python-modules/fifengine/default.nix b/pkgs/development/python-modules/fifengine/default.nix
index d8e34d97a2fe..cdc8a9c6220a 100644
--- a/pkgs/development/python-modules/fifengine/default.nix
+++ b/pkgs/development/python-modules/fifengine/default.nix
@@ -2,7 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch,
+  fetchpatch2,
   toPythonModule,
   python,
   pythonImportsCheckHook,
@@ -30,7 +30,7 @@ let
   # commit behind the fife 0.4.3-1 upload.
   debianPatch =
     { name, hash }:
-    fetchpatch {
+    fetchpatch2 {
       inherit name hash;
       url = "https://salsa.debian.org/games-team/fife/-/raw/913e09dd8ec30530fb08e1a3e12c885d228cb3fd/debian/patches/${name}";
     };
