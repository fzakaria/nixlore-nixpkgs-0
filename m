From: "Christian Friedow" <christian@friedow.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.weasyprint: 69.0 -> 70.0
Date: Tue, 01 Dec 2026 08:38:03 +0000
Message-ID: <596014.patch.0325465866a2@nixpkgs.nixlore.dev>
In-Reply-To: <596014@nixpkgs.nixlore.dev>
References: <596014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596014/commits/0325465866a2e71af6abf5d11a77d03ab8228e6b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/Kozea/WeasyPrint/releases/tag/v70.0

Replace library-paths.patch with substituteInPlace. The patch rewrote the
whole block of _dlopen() calls in weasyprint/text/ffi.py and failed to
apply whenever upstream touched it (e.g. the new harfbuzz_vector library
in 70.0), which broke automatic updates. Now only the first library name
of each call is replaced with its store path, and _dlopen() is restricted
to that name so no host libraries can be picked up.

libharfbuzz-vector is optional and only available when harfbuzz is built
with withVector = true; without it, COLR emoji fonts are not rendered.

Drop the fix-unicode-test patch, which is included in this release.

Assisted-by: omp (Claude Opus 5.5)
(cherry picked from commit 121d28ec9b26d3acda5cf41a6f3e6085aa552af7)
---
 .../python-modules/weasyprint/default.nix     | 39 ++++++++++---------
 .../weasyprint/library-paths.patch            | 36 -----------------
 2 files changed, 20 insertions(+), 55 deletions(-)
 delete mode 100644 pkgs/development/python-modules/weasyprint/library-paths.patch

diff --git a/pkgs/development/python-modules/weasyprint/default.nix b/pkgs/development/python-modules/weasyprint/default.nix
index 9aef97c0d127..9124a3232e74 100644
--- a/pkgs/development/python-modules/weasyprint/default.nix
+++ b/pkgs/development/python-modules/weasyprint/default.nix
@@ -4,7 +4,6 @@
   pkgs,
   buildPythonPackage,
   fetchFromGitHub,
-  fetchpatch2,
   fontconfig,
   glib,
   harfbuzz,
@@ -28,14 +27,16 @@
   # tests
   pytest-cov-stub,
   pytestCheckHook,
-  replaceVars,
   versionCheckHook,
   writableTmpDirAsHomeHook,
 }:
 
+let
+  libPath = pkg: name: "${lib.getLib pkg}/lib/${name}${stdenv.hostPlatform.extensions.sharedLibrary}";
+in
 buildPythonPackage (finalAttrs: {
   pname = "weasyprint";
-  version = "69.0";
+  version = "70.0";
   pyproject = true;
 
   __darwinAllowLocalNetworking = true;
@@ -44,24 +45,24 @@ buildPythonPackage (finalAttrs: {
     owner = "Kozea";
     repo = "WeasyPrint";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-kd5ei3dBty8VL0ATPz8LZFP+UTUq7yTjuDtO1s/fdxg=";
+    hash = "sha256-tb/E27Vmt3xh0MyWv25WVm1eIDo+OtNFKhap8alZaUo=";
   };
 
-  patches = [
-    (replaceVars ./library-paths.patch {
-      fontconfig = "${fontconfig.lib}/lib/libfontconfig${stdenv.hostPlatform.extensions.sharedLibrary}";
-      gobject = "${glib.out}/lib/libgobject-2.0${stdenv.hostPlatform.extensions.sharedLibrary}";
-      harfbuzz = "${harfbuzz.out}/lib/libharfbuzz${stdenv.hostPlatform.extensions.sharedLibrary}";
-      harfbuzz_subset = "${harfbuzz.out}/lib/libharfbuzz-subset${stdenv.hostPlatform.extensions.sharedLibrary}";
-      pango = "${pango.out}/lib/libpango-1.0${stdenv.hostPlatform.extensions.sharedLibrary}";
-      pangoft2 = "${pango.out}/lib/libpangoft2-1.0${stdenv.hostPlatform.extensions.sharedLibrary}";
-    })
-    (fetchpatch2 {
-      name = "fix-unicode-test";
-      url = "https://github.com/Kozea/WeasyPrint/commit/b2efb459fbe7f7fd35ab9078734121cb87d3d65a.patch?full_index=1";
-      hash = "sha256-uixfpg9fvkdNmSTqz/M1c1vkV/mJDqOs7zDAunn2rEY=";
-    })
-  ];
+  # Upstream tries several library names per platform; point the first one at
+  # the store path and only try that one, so no host libraries are ever picked up.
+  # libharfbuzz-vector is optional (COLR emoji fonts) and only present when
+  # harfbuzz is built with `withVector = true`.
+  postPatch = ''
+    substituteInPlace weasyprint/text/ffi.py \
+      --replace-fail "for name in names:" "for name in names[:1]:" \
+      --replace-fail "'libgobject-2.0-0'" "'${libPath glib "libgobject-2.0"}'" \
+      --replace-fail "'libpango-1.0-0'" "'${libPath pango "libpango-1.0"}'" \
+      --replace-fail "'libpangoft2-1.0-0'" "'${libPath pango "libpangoft2-1.0"}'" \
+      --replace-fail "'libharfbuzz-0'" "'${libPath harfbuzz "libharfbuzz"}'" \
+      --replace-fail "'libharfbuzz-subset-0'" "'${libPath harfbuzz "libharfbuzz-subset"}'" \
+      --replace-fail "'libharfbuzz-vector-0'" "'${libPath harfbuzz "libharfbuzz-vector"}'" \
+      --replace-fail "'libfontconfig-1'" "'${libPath fontconfig "libfontconfig"}'"
+  '';
 
   build-system = [ flit-core ];
 
diff --git a/pkgs/development/python-modules/weasyprint/library-paths.patch b/pkgs/development/python-modules/weasyprint/library-paths.patch
deleted file mode 100644
index 6053fbdc1ef0..000000000000
--- a/pkgs/development/python-modules/weasyprint/library-paths.patch
+++ /dev/null
@@ -1,36 +0,0 @@
-diff --git a/weasyprint/text/ffi.py b/weasyprint/text/ffi.py
-index f57da3c..c50e41d 100644
---- a/weasyprint/text/ffi.py
-+++ b/weasyprint/text/ffi.py
-@@ -473,25 +473,12 @@ if hasattr(os, 'add_dll_directory') and not hasattr(sys, 'frozen'):  # pragma: n
-         with suppress((OSError, FileNotFoundError)):
-             os.add_dll_directory(dll_directory)
- 
--gobject = _dlopen(
--    ffi, 'libgobject-2.0-0', 'gobject-2.0-0', 'gobject-2.0',
--    'libgobject-2.0.so.0', 'libgobject-2.0.0.dylib', 'libgobject-2.0-0.dll')
--pango = _dlopen(
--    ffi, 'libpango-1.0-0', 'pango-1.0-0', 'pango-1.0', 'libpango-1.0.so.0',
--    'libpango-1.0.dylib', 'libpango-1.0-0.dll')
--harfbuzz = _dlopen(
--    ffi, 'libharfbuzz-0', 'harfbuzz', 'harfbuzz-0.0',
--    'libharfbuzz.so.0', 'libharfbuzz.0.dylib', 'libharfbuzz-0.dll')
--harfbuzz_subset = _dlopen(
--    ffi, 'libharfbuzz-subset-0', 'harfbuzz-subset', 'harfbuzz-subset-0.0',
--    'libharfbuzz-subset.so.0', 'libharfbuzz-subset.0.dylib', 'libharfbuzz-subset-0.dll',
--    allow_fail=True)
--fontconfig = _dlopen(
--    ffi, 'libfontconfig-1', 'fontconfig-1', 'fontconfig',
--    'libfontconfig.so.1', 'libfontconfig.1.dylib', 'libfontconfig-1.dll')
--pangoft2 = _dlopen(
--    ffi, 'libpangoft2-1.0-0', 'pangoft2-1.0-0', 'pangoft2-1.0',
--    'libpangoft2-1.0.so.0', 'libpangoft2-1.0.dylib', 'libpangoft2-1.0-0.dll')
-+gobject = _dlopen(ffi, '@gobject@')
-+pango = _dlopen(ffi, '@pango@')
-+harfbuzz = _dlopen(ffi, '@harfbuzz@')
-+harfbuzz_subset = _dlopen(ffi, '@harfbuzz_subset@', allow_fail=True)
-+fontconfig = _dlopen(ffi, '@fontconfig@')
-+pangoft2 = _dlopen(ffi, '@pangoft2@')
- 
- gobject.g_type_init()
- 
