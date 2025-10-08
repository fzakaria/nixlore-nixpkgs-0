From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] dtc: Clean-up derivation a little
Date: Wed, 08 Oct 2025 20:16:52 +0000
Message-ID: <450055.patch.748797ed6229@nixpkgs.nixlore.dev>
In-Reply-To: <450055@nixpkgs.nixlore.dev>
References: <450055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450055/commits/748797ed62298eb868d3af513b801a8b7352060a
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dt/dtc/package.nix       | 74 +++++++++++++++------------
 pkgs/by-name/dt/dtc/python-path.patch | 12 -----
 2 files changed, 42 insertions(+), 44 deletions(-)
 delete mode 100644 pkgs/by-name/dt/dtc/python-path.patch

diff --git a/pkgs/by-name/dt/dtc/package.nix b/pkgs/by-name/dt/dtc/package.nix
index 04db038594ac..0dd0328442c5 100644
--- a/pkgs/by-name/dt/dtc/package.nix
+++ b/pkgs/by-name/dt/dtc/package.nix
@@ -1,5 +1,6 @@
 {
   stdenv,
+  pkgsBuildBuild,
   lib,
   fetchpatch2,
   fetchzip,
@@ -8,14 +9,17 @@
   flex,
   bison,
   pkg-config,
-  which,
-  pythonSupport ? false,
-  python ? null,
-  replaceVars,
   swig,
   libyaml,
+  bash,
+  testers,
+  pythonSupport ? false,
+  python3,
+  setuptools-scm ? null,
 }:
 
+assert pythonSupport -> setuptools-scm != null;
+
 stdenv.mkDerivation (finalAttrs: {
   pname = "dtc";
   version = "1.7.2";
@@ -39,43 +43,46 @@ stdenv.mkDerivation (finalAttrs: {
       url = "https://github.com/dgibson/dtc/commit/ce1d8588880aecd7af264e422a16a8b33617cef7.patch";
       hash = "sha256-t1CxKnbCXUArtVcniAIdNvahOGXPbYhPCZiTynGLvfo=";
     })
-  ]
-  ++
-    lib.optional pythonSupport
-      # Make Meson use our Python version, not the one it was built with itself
-      (
-        replaceVars ./python-path.patch {
-          python_bin = lib.getExe python;
-        }
-      );
+  ];
 
-  env.SETUPTOOLS_SCM_PRETEND_VERSION = finalAttrs.version;
+  postPatch = ''
+    patchShebangs --build setup.py
 
+    # Tell meson to get the build platform python
+    substituteInPlace meson.build \
+      --replace-fail "installation(required" "installation('${lib.getExe pkgsBuildBuild.python3}', required"
+
+    # Align the name with pypi
+    substituteInPlace setup.py \
+      --replace-fail "name='libfdt'," "name='pylibfdt',"
+  '';
+
+  env = {
+    SETUPTOOLS_SCM_PRETEND_VERSION = finalAttrs.version;
+    # Required for installation of Python library and is innocuous otherwise.
+    DESTDIR = "/";
+  };
+
+  strictDeps = true;
+
+  depsBuildBuild = [ python3 ];
   nativeBuildInputs = [
     meson
     ninja
     flex
     bison
     pkg-config
-    which
   ]
   ++ lib.optionals pythonSupport [
-    python
-    python.pkgs.setuptools-scm
+    python3
+    setuptools-scm
     swig
   ];
 
-  buildInputs = [ libyaml ];
-
-  postPatch = ''
-    patchShebangs setup.py
-
-    # Align the name with pypi
-    sed -i "s/name='libfdt',/name='pylibfdt',/" setup.py
-  '';
-
-  # Required for installation of Python library and is innocuous otherwise.
-  env.DESTDIR = "/";
+  buildInputs = [
+    libyaml
+    bash
+  ];
 
   mesonAutoFeatures = "auto";
   mesonFlags = [
@@ -99,12 +106,15 @@ stdenv.mkDerivation (finalAttrs: {
       # hostPlatform binaries during the configurePhase.
       (with stdenv; buildPlatform.canExecute hostPlatform);
 
-  meta = with lib; {
+  passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+
+  meta = {
     description = "Device Tree Compiler";
     homepage = "https://git.kernel.org/pub/scm/utils/dtc/dtc.git";
-    license = licenses.gpl2Plus; # dtc itself is GPLv2, libfdt is dual GPL/BSD
-    maintainers = [ maintainers.dezgeg ];
-    platforms = platforms.unix;
+    pkgConfigModules = [ "libfdt" ];
+    license = lib.licenses.gpl2Plus; # dtc itself is GPLv2, libfdt is dual GPL/BSD
+    maintainers = [ lib.maintainers.dezgeg ];
+    platforms = lib.platforms.unix;
     mainProgram = "dtc";
   };
 })
diff --git a/pkgs/by-name/dt/dtc/python-path.patch b/pkgs/by-name/dt/dtc/python-path.patch
deleted file mode 100644
index 6163dc0b294d..000000000000
--- a/pkgs/by-name/dt/dtc/python-path.patch
+++ /dev/null
@@ -1,12 +0,0 @@
-diff --git a/meson.build b/meson.build
-index 310699f..4e2b8a4 100644
---- a/meson.build
-+++ b/meson.build
-@@ -48,7 +48,7 @@ if not valgrind.found()
- endif
- 
- py = import('python')
--py = py.find_installation(required: get_option('python'))
-+py = py.find_installation('@python_bin@', required: get_option('python'))
- swig = find_program('swig', required: get_option('python'))
- pylibfdt_enabled = not meson.is_cross_build() and py.found() and swig.found() ? true : false
