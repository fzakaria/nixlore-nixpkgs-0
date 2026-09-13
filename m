From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dtc: 1.7.2 -> 1.8.1
Date: Sun, 13 Sep 2026 18:13:53 +0000
Message-ID: <562969.patch.5fc894118b33@nixpkgs.nixlore.dev>
In-Reply-To: <562969@nixpkgs.nixlore.dev>
References: <562969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562969/commits/5fc894118b338a35662667003c65d818b463abaa
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/dgibson/dtc/compare/v1.7.2...v1.8.1
---
 pkgs/by-name/dt/dtc/package.nix  |  52 ++++++-----
 pkgs/by-name/dt/dtc/static.patch | 150 -------------------------------
 2 files changed, 28 insertions(+), 174 deletions(-)
 delete mode 100644 pkgs/by-name/dt/dtc/static.patch

diff --git a/pkgs/by-name/dt/dtc/package.nix b/pkgs/by-name/dt/dtc/package.nix
index 17fe8f5653e3..c05cd70b2b4a 100644
--- a/pkgs/by-name/dt/dtc/package.nix
+++ b/pkgs/by-name/dt/dtc/package.nix
@@ -14,40 +14,43 @@
   replaceVars,
   swig,
   libyaml,
+  gitUpdater,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "dtc";
-  version = "1.7.2";
+  version = "1.8.1";
 
   src = fetchzip {
     url = "https://git.kernel.org/pub/scm/utils/dtc/dtc.git/snapshot/dtc-v${finalAttrs.version}.tar.gz";
-    hash = "sha256-KZCzrvdWd6zfQHppjyp4XzqNCfH2UnuRneu+BNIRVAY=";
+    hash = "sha256-l32ZGygimwSB2xmwQEvS+C2c5n86OMH92jQZ/tPI+YI=";
   };
 
   patches = [
-    # backport of https://github.com/dgibson/dtc/pull/141
-    # to 1.7.2, to drop in 1.8.
-    ./static.patch
-    # backport fix for SWIG 4.3
+    # These 4 patches fix build failures on x86_64-linux for tests/dumptrees by replacing it.
     (fetchpatch2 {
-      url = "https://github.com/dgibson/dtc/commit/9a969f3b70b07bbf1c9df44a38d7f8d1d3a6e2a5.patch";
-      hash = "sha256-YrRzc3ATNmU6LYNHEQeU8wtjt1Ap7/gNFvtRR14PQEE=";
+      url = "https://github.com/dgibson/dtc/commit/9b53b9a4c2f953a37d8f68d72f5910b20cf5aee0.patch?full_index=1";
+      hash = "sha256-HHX3zg1uwD3ZFHbHcANX85gNDpeEMVbkG7zMhyc/87k=";
     })
-    # glibc-2.41 support
     (fetchpatch2 {
-      url = "https://github.com/dgibson/dtc/commit/ce1d8588880aecd7af264e422a16a8b33617cef7.patch";
-      hash = "sha256-t1CxKnbCXUArtVcniAIdNvahOGXPbYhPCZiTynGLvfo=";
+      url = "https://github.com/dgibson/dtc/commit/f116f4800edce6cd58f680a36fbaed656018d528.patch?full_index=1";
+      hash = "sha256-XcLzfruD3DGs4girNxsqrhBW3Ct/+vAltn8OzIRyU6w=";
+    })
+    (fetchpatch2 {
+      url = "https://github.com/dgibson/dtc/commit/4df9ca4c8ddb83c40900bf13916b42914a25caf4.patch?full_index=1";
+      hash = "sha256-ap3D2DxHxLYOSJPhWAUP/nooi/n2/wLc65NfbjlYl2M=";
+    })
+    (fetchpatch2 {
+      url = "https://github.com/dgibson/dtc/commit/214372a27398121f8266cf9bb9592561508c4c0f.patch?full_index=1";
+      hash = "sha256-Fk0dA1J14NsIfd5qSknOMkB769TEwvWem8e+uEleM84=";
     })
   ]
-  ++
-    lib.optional pythonSupport
-      # Make Meson use our Python version, not the one it was built with itself
-      (
-        replaceVars ./python-path.patch {
-          python_bin = lib.getExe python;
-        }
-      );
+  ++ lib.optionals pythonSupport [
+    # Make Meson use our Python version, not the one it was built with itself
+    (replaceVars ./python-path.patch {
+      python_bin = lib.getExe python;
+    })
+  ];
 
   nativeBuildInputs = [
     meson
@@ -55,21 +58,17 @@ stdenv.mkDerivation (finalAttrs: {
     flex
     bison
     pkg-config
-    which
   ]
   ++ lib.optionals pythonSupport [
     python
-    python.pkgs.setuptools-scm
     swig
   ];
 
   buildInputs = [ libyaml ];
 
   postPatch = ''
-    patchShebangs setup.py
-
     # Align the name with pypi
-    sed -i "s/name='libfdt',/name='pylibfdt',/" setup.py
+    substituteInPlace pyproject.toml --replace-fail "name = 'libfdt'" "name = 'pylibfdt'"
   '';
 
   # Required for installation of Python library and is innocuous otherwise.
@@ -97,6 +96,11 @@ stdenv.mkDerivation (finalAttrs: {
       # hostPlatform binaries during the configurePhase.
       (with stdenv; buildPlatform.canExecute hostPlatform);
 
+  passthru.updateScript = gitUpdater {
+    url = "https://git.kernel.org/pub/scm/utils/dtc/dtc.git";
+    rev-prefix = "v";
+  };
+
   meta = {
     description = "Device Tree Compiler";
     homepage = "https://git.kernel.org/pub/scm/utils/dtc/dtc.git";
diff --git a/pkgs/by-name/dt/dtc/static.patch b/pkgs/by-name/dt/dtc/static.patch
deleted file mode 100644
index 5b368e07243a..000000000000
--- a/pkgs/by-name/dt/dtc/static.patch
+++ /dev/null
@@ -1,150 +0,0 @@
-commit a881a5b110d2f23a11924604bff64ab3c2755bc6
-Author: Brandon Maier <brandon.maier@gmail.com>
-Date:   Thu Mar 6 20:30:47 2025 -0600
-
-    meson: support building libfdt without static library
-    
-    Some packaging systems like NixOS don't support compiling static
-    libraries. However libfdt's meson.build uses `both_library()` which
-    forces the build to always compile shared and static libraries. Removing
-    `both_library()` will make packaging easier.
-    
-    libfdt uses `both_libraries()` to support the 'static-build' option.
-    But we do not need the 'static-build' option as Meson can natively
-    build static using
-    
-    > meson setup builddir/ -Dc_link_args='-static' --prefer-static --default-library=static
-    
-    So drop 'static-build' and then replace `both_libraries()` with
-    `library()`.
-    
-    Signed-off-by: Brandon Maier <brandon.maier@gmail.com>
-    Signed-off-by: David Gibson <david@gibson.dropbear.id.au>
-
-diff --git a/libfdt/meson.build b/libfdt/meson.build
-index bf8343f..c2f4bd6 100644
---- a/libfdt/meson.build
-+++ b/libfdt/meson.build
-@@ -26,7 +26,7 @@ else
- endif
- 
- link_args += version_script
--libfdt = both_libraries(
-+libfdt = library(
-   'fdt', sources,
-   version: meson.project_version(),
-   link_args: link_args,
-@@ -34,17 +34,11 @@ libfdt = both_libraries(
-   install: true,
- )
- 
--if static_build
--  link_with = libfdt.get_static_lib()
--else
--  link_with = libfdt.get_shared_lib()
--endif
--
- libfdt_inc = include_directories('.')
- 
- libfdt_dep = declare_dependency(
-   include_directories: libfdt_inc,
--  link_with: link_with,
-+  link_with: libfdt,
- )
- 
- install_headers(
-diff --git a/meson.build b/meson.build
-index 310699f..603ffaa 100644
---- a/meson.build
-+++ b/meson.build
-@@ -1,7 +1,7 @@
- project('dtc', 'c',
-   version: files('VERSION.txt'),
-   license: ['GPL2+', 'BSD-2'],
--  default_options: 'werror=true',
-+  default_options: ['werror=true', 'default_library=both'],
-   meson_version: '>=0.57.0'
- )
- 
-@@ -27,16 +27,8 @@ add_project_arguments(
-   language: 'c'
- )
- 
--if get_option('static-build')
--  static_build = true
--  extra_link_args = ['-static']
--else
--  static_build = false
--  extra_link_args = []
--endif
--
- yamltree = 'yamltree.c'
--yaml = dependency('yaml-0.1', version: '>=0.2.3', required: get_option('yaml'), static: static_build)
-+yaml = dependency('yaml-0.1', version: '>=0.2.3', required: get_option('yaml'))
- if not yaml.found()
-   add_project_arguments('-DNO_YAML', language: 'c')
-   yamltree = []
-@@ -92,7 +84,6 @@ if get_option('tools')
-       ],
-       dependencies: util_dep,
-       install: true,
--      link_args: extra_link_args,
-     )
-   endif
- 
-@@ -113,11 +104,10 @@ if get_option('tools')
-     ],
-     dependencies: [util_dep, yaml],
-     install: true,
--    link_args: extra_link_args,
-   )
- 
-   foreach e: ['fdtdump', 'fdtget', 'fdtput', 'fdtoverlay']
--    dtc_tools += executable(e, files(e + '.c'), dependencies: util_dep, install: true, link_args: extra_link_args)
-+    dtc_tools += executable(e, files(e + '.c'), dependencies: util_dep, install: true)
-   endforeach
- 
-   install_data(
-diff --git a/meson_options.txt b/meson_options.txt
-index 36f391a..62b31b3 100644
---- a/meson_options.txt
-+++ b/meson_options.txt
-@@ -8,7 +8,5 @@ option('valgrind', type: 'feature', value: 'auto',
-        description: 'Valgrind support')
- option('python', type: 'feature', value: 'auto',
-        description: 'Build pylibfdt Python library')
--option('static-build', type: 'boolean', value: false,
--       description: 'Build static binaries')
- option('tests', type: 'boolean', value: true,
-        description: 'Build tests')
-diff --git a/tests/meson.build b/tests/meson.build
-index 9cf6e3d..baed174 100644
---- a/tests/meson.build
-+++ b/tests/meson.build
-@@ -96,22 +96,20 @@ tests += [
-   'truncated_string',
- ]
- 
-+test_deps = [testutil_dep, util_dep, libfdt_dep]
-+
- dl = cc.find_library('dl', required: false)
--if dl.found() and not static_build
-+if dl.found()
-   tests += [
-     'asm_tree_dump',
-     'value-labels',
-   ]
--endif
--
--test_deps = [testutil_dep, util_dep, libfdt_dep]
--if not static_build
-   test_deps += [dl]
- endif
- 
- tests_exe = []
- foreach t: tests
--  tests_exe += executable(t, files(t + '.c'), dependencies: test_deps, link_args: extra_link_args)
-+  tests_exe += executable(t, files(t + '.c'), dependencies: test_deps)
- endforeach
- 
- run_tests = find_program('run_tests.sh')
