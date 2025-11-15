From: "gileri" <e+pgp9225@linuxw.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cortex-command-community-project: 6.2.2 -> 6.2.2-unstable-2025-11-30
Date: Sat, 15 Nov 2025 20:16:02 +0000
Message-ID: <462037.patch.e224b4f91809@nixpkgs.nixlore.dev>
In-Reply-To: <462037@nixpkgs.nixlore.dev>
References: <462037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462037/commits/e224b4f9180909d556f52fa2049bff15c698f001
X-GitHub-Login: gileri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unvendor sdl3 and tracy. Other deps may be unvendored too if possible.
---
 .../nix-build.patch                           | 75 +++++++++++++++++++
 .../package.nix                               | 28 +++----
 2 files changed, 89 insertions(+), 14 deletions(-)
 create mode 100644 pkgs/by-name/co/cortex-command-community-project/nix-build.patch

diff --git a/pkgs/by-name/co/cortex-command-community-project/nix-build.patch b/pkgs/by-name/co/cortex-command-community-project/nix-build.patch
new file mode 100644
index 000000000000..2591a08ccf91
--- /dev/null
+++ b/pkgs/by-name/co/cortex-command-community-project/nix-build.patch
@@ -0,0 +1,75 @@
+diff --git a/external/include/meson.build b/external/include/meson.build
+index 32d57f889..08cbfbff1 100644
+--- a/external/include/meson.build
++++ b/external/include/meson.build
+@@ -1,5 +1,4 @@
+ external_inc_dirs = [include_directories('boost_1_75',
+-                                         'fmod-2.2.13',
+                                          'fmod-2.2.13',
+                                          'glad-2.0.0-beta',
+                                          'glm-0.9.9.8',
+diff --git a/external/sources/LuaJIT-2.1/src/meson.build b/external/sources/LuaJIT-2.1/src/meson.build
+index 2a6b9060d..2c0f33082 100644
+--- a/external/sources/LuaJIT-2.1/src/meson.build
++++ b/external/sources/LuaJIT-2.1/src/meson.build
+@@ -49,10 +49,10 @@ if host_machine.system() == 'darwin'
+     lj_defines += '-DLUAJIT_UNWIND_EXTERNAL'
+ elif host_machine.system() != 'windows'
+     if 'NO_UNWIND' not in dasm_args
+-        test_unwind = run_command('test-unwind.sh', ' '.join(cc.cmd_array()), check : false)
+-        if test_unwind.stdout().strip() == 'E'
+-            lj_defines += '-DLUAJIT_UNWIND_EXTERNAL'
+-        endif
++        # test_unwind = run_command('test-unwind.sh', ' '.join(cc.cmd_array()), check : false)
++        # if test_unwind.stdout().strip() == 'E'
++        lj_defines += '-DLUAJIT_UNWIND_EXTERNAL'
++        # endif
+     endif
+ endif
+ 
+diff --git a/meson.build b/meson.build
+index 62b313c7a..763c3afc6 100644
+--- a/meson.build
++++ b/meson.build
+@@ -192,8 +192,8 @@ endif
+ #### Platform Common External Libraries ####
+ if host_machine.system() in ['linux','darwin']
+   deps += [
+-    #dependency(['sdl3']),
+-    #dependency('SDL3_image'),
++    dependency('sdl3'),
++    dependency('sdl3-image'),
+     dependency('flac'),
+     dependency('minizip'),
+     dependency('threads'),
+@@ -227,20 +227,6 @@ external_objects = []
+ external_libs = []
+ subdir('external')
+ 
+-sdl3_opt = cmake.subproject_options()
+-sdl3_opt.add_cmake_defines({'CMAKE_POSITION_INDEPENDENT_CODE': get_option('b_staticpic'), 'BUILD_SHARED_LIBS':false, 'BUILD_STATIC_LIBS': true})
+-sdl3_opt.append_compile_args('c','-DUSE_XINPUT2_KEYBOARD')
+-if host_machine.system() == 'darwin'
+-  sdl3_dep = dependency('sdl3')
+-else
+-  sdl3_proj = cmake.subproject('SDL3-3.2.10', options: sdl3_opt)
+-  sdl3_dep = sdl3_proj.dependency('SDL3-static')
+-  meson.override_dependency('sdl3', sdl3_dep)
+-endif
+-
+-sdl3_image_proj = subproject('SDL3_image-3.2.4')
+-sdl3_image_dep = sdl3_image_proj.get_variable('sdl3_image_dep')
+-
+ boost_dep = declare_dependency(include_directories: include_directories('external/include/boost_1_75'))
+ meson.override_dependency('boost-175', boost_dep)
+ install_rpath = prefix/get_option('fmod_dir')
+@@ -254,7 +240,8 @@ luabind_proj = subproject('luabind-0.7.1')
+ luabind_dep = dependency('luabind')
+ raknet_proj = subproject('RakNet')
+ raknet_dep = dependency('RakNet')
+-tracy_proj = subproject('tracy')
++sdl3_dep = dependency('sdl3')
++sdl3_image_dep = dependency('sdl3-image')
+ tracy_dep = dependency('tracy')
+ deps += [sdl3_dep, sdl3_image_dep, allegro_dep, luajit_dep, loadpng_dep, raknet_dep, boost_dep, tracy_dep]
+ 
diff --git a/pkgs/by-name/co/cortex-command-community-project/package.nix b/pkgs/by-name/co/cortex-command-community-project/package.nix
index 80198390624b..756a9fca176c 100644
--- a/pkgs/by-name/co/cortex-command-community-project/package.nix
+++ b/pkgs/by-name/co/cortex-command-community-project/package.nix
@@ -4,38 +4,37 @@
   fetchpatch,
   flac,
   lib,
+  libbfd,
   libGL,
   libpng,
   libpulseaudio,
   lz4,
-  luajit,
   meson,
   minizip,
   ninja,
   nix-update-script,
   pkg-config,
-  SDL2,
-  SDL2_image,
+  sdl3,
+  sdl3-image,
+  tracy,
   onetbb,
 }:
 
 stdenv.mkDerivation rec {
   pname = "cortex-command-community-project";
-  version = "6.2.2";
+  version = "6.2.2-unstable-2025-11-30";
 
   src = fetchFromGitHub {
     owner = "cortex-command-community";
     repo = "Cortex-Command-Community-Project";
-    tag = "v${version}";
-    hash = "sha256-srbV6Nh+ecyV0dkY835vhzpMSzmnvANym453L72cmGI=";
+    rev = "2906eb86ddf1a41f4526fb0a4142bcd2c7c37b75";
+    hash = "sha256-uPQRYXotcbqyneqQdppI9oJBmM61KMfHoapQJG7dta0=";
   };
 
+  # src = ./Cortex-Command-Community-Project;
+
   patches = [
-    (fetchpatch {
-      name = "runner.patch";
-      url = "https://github.com/cortex-command-community/Cortex-Command-Community-Project/commit/0aa22156567d48cb12ac39e31aec8aeb0ea7fb83.patch";
-      hash = "sha256-2rpJtKjRebjVOjj3wlNfFBQjbn9UdEcIBWCkyZgzd+8=";
-    })
+    ./nix-build.patch
   ];
 
   postFixup = ''
@@ -49,16 +48,17 @@ stdenv.mkDerivation rec {
   ];
 
   buildInputs = [
-    SDL2
+    sdl3
     flac
+    libbfd
     libpng
     libpulseaudio
     libGL
     lz4
-    luajit
     minizip
-    SDL2_image
+    sdl3-image
     onetbb
+    tracy
   ];
 
   passthru.updateScript = nix-update-script { };
