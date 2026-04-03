From: "Elliot Berman" <eberman@anduril.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] ufdt: init libufdt
Date: Fri, 03 Apr 2026 22:56:33 +0000
Message-ID: <506429.patch.4af3d1493b54@nixpkgs.nixlore.dev>
In-Reply-To: <506429@nixpkgs.nixlore.dev>
References: <506429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506429/commits/4af3d1493b546decd8b36619e0840a0ebb03d3f5
X-GitHub-Login: elliotberman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libufdt is an alternative library to libfdt which implements better
Devicetree overlay operations. It lives in AOSP and has Soong/Android.bp
build system description. I've ported the Android.bp descriptions into a
meson.build file.
---
 pkgs/by-name/uf/ufdt/meson.build | 80 ++++++++++++++++++++++++++++++++
 pkgs/by-name/uf/ufdt/package.nix | 76 ++++++++++++++++++++++++++++++
 2 files changed, 156 insertions(+)
 create mode 100644 pkgs/by-name/uf/ufdt/meson.build
 create mode 100644 pkgs/by-name/uf/ufdt/package.nix

diff --git a/pkgs/by-name/uf/ufdt/meson.build b/pkgs/by-name/uf/ufdt/meson.build
new file mode 100644
index 000000000000..380afaa26d40
--- /dev/null
+++ b/pkgs/by-name/uf/ufdt/meson.build
@@ -0,0 +1,80 @@
+project('libufdt', 'c',
+  default_options : ['warning_level=2'])
+
+libfdt_dep = dependency('libfdt')
+
+sysdeps_inc = include_directories('sysdeps/include')
+libufdt_sysdeps = static_library('ufdt_sysdeps',
+  'sysdeps/libufdt_sysdeps_posix.c',
+  include_directories : sysdeps_inc,
+)
+sysdeps_dep = declare_dependency(
+  link_with : libufdt_sysdeps,
+  include_directories : sysdeps_inc,
+)
+
+libufdt_inc = include_directories('include', '.')
+libufdt = shared_library('ufdt',
+  files(
+    'ufdt_overlay.c',
+    'ufdt_convert.c',
+    'ufdt_node.c',
+    'ufdt_node_pool.c',
+    'ufdt_prop_dict.c',
+  ),
+  include_directories : [libufdt_inc, sysdeps_inc],
+  dependencies : [libfdt_dep, sysdeps_dep],
+  install : true,
+)
+libufdt_dep = declare_dependency(
+  link_with : libufdt,
+  include_directories : libufdt_inc,
+  dependencies : [libfdt_dep, sysdeps_dep],
+)
+
+pkg = import('pkgconfig')
+pkg.generate(libufdt)
+
+install_headers(
+  'include/libufdt.h',
+  'include/ufdt_overlay.h',
+  'include/ufdt_overlay_internal.h',
+  'include/ufdt_node_pool.h',
+  'include/ufdt_types.h',
+  'sysdeps/include/libufdt_sysdeps.h',
+)
+
+install_data(
+  'utils/src/mkdtboimg.py',
+  install_dir : get_option('bindir'),
+  install_mode : 'rwxr-xr-x',
+  rename : 'mkdtboimg',
+)
+
+test_inc = include_directories('tests/src')
+
+ufdt_apply_overlay_exe = executable('ufdt_apply_overlay',
+  files('tests/src/ufdt_overlay_test_app.c', 'tests/src/util.c'),
+  include_directories : test_inc,
+  c_args : ['-Wno-error=format'],
+  dependencies : libufdt_dep,
+  install : true,
+)
+
+# libfdt reference implementation used by tests for comparison
+fdt_apply_overlay_exe = executable('fdt_apply_overlay',
+  files('tests/src/fdt_overlay_test_app.c', 'tests/src/util.c'),
+  include_directories : test_inc,
+  c_args : ['-Wno-error=format'],
+  dependencies : [libfdt_dep, sysdeps_dep],
+)
+
+test_env = environment()
+test_env.prepend('PATH', meson.current_build_dir())
+test_env.set('ANDROID_BUILD_TOP', '1') # run_tests.sh checks this is non-empty; any value satisfies it
+
+test('libufdt', find_program('tests/run_tests.sh'),
+  workdir : meson.current_source_dir() / 'tests',
+  env     : test_env,
+  depends : [fdt_apply_overlay_exe, ufdt_apply_overlay_exe],
+)
diff --git a/pkgs/by-name/uf/ufdt/package.nix b/pkgs/by-name/uf/ufdt/package.nix
new file mode 100644
index 000000000000..6441014f0520
--- /dev/null
+++ b/pkgs/by-name/uf/ufdt/package.nix
@@ -0,0 +1,76 @@
+{
+  bash,
+  diffutils,
+  dtc,
+  fetchFromGitiles,
+  lib,
+  meson,
+  ninja,
+  pkg-config,
+  python3,
+  stdenv,
+  unstableGitUpdater,
+}:
+let
+  url = "https://android.googlesource.com/platform/system/libufdt";
+in
+stdenv.mkDerivation {
+  pname = "libufdt";
+  version = "0-unstable-2026-05-14";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitiles {
+    inherit url;
+    rev = "be62b37978e6cf0ab5115701ec4afeaa463e7533";
+    hash = "sha256-kWD3U5BLCFnPQpjn5aYPklrAbBtyIWXQWZcvyVvZef8=";
+  };
+
+  # libufdt uses Android.bp files. The meson.build is derived from the Soong build files.
+  preConfigure = ''
+    cp ${./meson.build} meson.build
+  '';
+
+  outputs = [
+    "out"
+    "dev"
+  ];
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+  ];
+  buildInputs = [
+    dtc
+    python3
+  ];
+
+  postPatch = ''
+    patchShebangs tests/ utils/src/mkdtboimg.py
+  '';
+
+  doCheck = true;
+  mesonCheckFlags = [ "--verbose" ];
+  nativeCheckInputs = [
+    dtc
+    bash
+    diffutils
+  ];
+
+  passthru.updateScript = unstableGitUpdater {
+    inherit url;
+    branch = "main-kernel";
+    hardcodeZeroVersion = true;
+  };
+
+  meta = {
+    description = "Library and tools for manipulating Flattened Device Trees";
+    homepage = "https://android.googlesource.com/platform/system/libufdt";
+    license = lib.licenses.asl20;
+    mainProgram = "ufdt_apply_overlay";
+    maintainers = [ lib.maintainers.elliotberman ];
+    platforms = lib.platforms.linux;
+  };
+}
