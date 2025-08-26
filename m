From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: signal-desktop-bin: deprecate?
Date: Tue, 26 Aug 2025 20:43:04 +0000
Message-ID: <436458.c3225671323@nixpkgs.nixlore.dev>
In-Reply-To: <436458@nixpkgs.nixlore.dev>
References: <436458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/436458#issuecomment-3225671323
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`cctools.libtool` is quite handy. TIL - thanks!

That got me a bit further, with this patch:

```diff
diff --git a/pkgs/by-name/si/signal-desktop/package.nix b/pkgs/by-name/si/signal-desktop/package.nix
index a78be6416e64..dfeaad8cc8f3 100644
--- a/pkgs/by-name/si/signal-desktop/package.nix
+++ b/pkgs/by-name/si/signal-desktop/package.nix
@@ -274,6 +274,7 @@ stdenv.mkDerivation (finalAttrs: {
     platforms = [
       "x86_64-linux"
       "aarch64-linux"
+      "aarch64-darwin"
     ];
   };
 })
diff --git a/pkgs/by-name/si/signal-desktop/signal-sqlcipher.nix b/pkgs/by-name/si/signal-desktop/signal-sqlcipher.nix
index 99a8b79b90a1..6bec7818bf29 100644
--- a/pkgs/by-name/si/signal-desktop/signal-sqlcipher.nix
+++ b/pkgs/by-name/si/signal-desktop/signal-sqlcipher.nix
@@ -8,6 +8,8 @@
   cargo,
   dump_syms,
   python3,
+  xcodebuild,
+  cctools,
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "node-sqlcipher";
@@ -41,6 +43,10 @@ stdenv.mkDerivation (finalAttrs: {
     cargo
     dump_syms
     python3
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    xcodebuild
+    cctools.libtool
   ];
 
   buildPhase = ''
@@ -71,6 +77,6 @@ stdenv.mkDerivation (finalAttrs: {
       # deps/sqlcipher
       bsd3
     ];
-    platforms = lib.platforms.linux;
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
   };
 })
diff --git a/pkgs/by-name/si/signal-desktop/webrtc.nix b/pkgs/by-name/si/signal-desktop/webrtc.nix
index 51cdca0cfde5..b5be0379ddbe 100644
--- a/pkgs/by-name/si/signal-desktop/webrtc.nix
+++ b/pkgs/by-name/si/signal-desktop/webrtc.nix
@@ -11,9 +11,10 @@
   writeShellScriptBin,
   gclient2nix,
   rustc,
+  xcodebuild,
+  llvmPackages_21,
 }:
-
-stdenv.mkDerivation (finalAttrs: {
+(if stdenv.isDarwin then llvmPackages_21.stdenv else stdenv).mkDerivation (finalAttrs: {
   pname = "signal-webrtc";
   version = finalAttrs.gclientDeps."src".path.rev;
 
@@ -34,8 +35,13 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     glib
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
     alsa-lib
     pulseaudio
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    xcodebuild
   ];
 
   patches = [
@@ -46,7 +52,8 @@ stdenv.mkDerivation (finalAttrs: {
     substituteInPlace build/toolchain/linux/BUILD.gn \
       --replace-fail 'toolprefix = "aarch64-linux-gnu-"' 'toolprefix = ""'
     patchShebangs build/mac/should_use_hermetic_xcode.py
-
+  ''
+  + lib.optionalString stdenv.hostPlatform.isLinux ''
     substituteInPlace modules/audio_device/linux/pulseaudiosymboltable_linux.cc \
       --replace-fail "libpulse.so.0" "${pulseaudio}/lib/libpulse.so.0"
     substituteInPlace modules/audio_device/linux/alsasymboltable_linux.cc \
@@ -59,9 +66,7 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   gnFlags = [
-    ''target_os="linux"''
     "use_sysroot=false"
-    "is_clang=false"
     "treat_warnings_as_errors=false"
     "use_llvm_libatomic=false"
 
@@ -79,6 +84,14 @@ stdenv.mkDerivation (finalAttrs: {
     "rtc_enable_protobuf=false"
 
     ''rust_sysroot_absolute="${rustc}"''
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    ''target_os="linux"''
+    "is_clang=false"
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    ''target_os="mac"''
+    "is_clang=true"
   ];
   ninjaFlags = [ "webrtc" ];
 
@@ -95,6 +108,6 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/SignalApp/webrtc";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ ];
-    platforms = lib.platforms.linux;
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
   };
 })

```

I can get the build of `nix-build --attr signal-desktop.webrtc` to start, but it fails because ... this?

```log
       last 25 log lines:
       > unpackPhase completed in 1 minutes 30 seconds
       > Running phase: patchPhase
       > applying patch /nix/store/l9l57xz6v6ydb46ckh8aw2mh3glk5g1a-webrtc-fix-gcc-build.patch
       > patching file p2p/base/port_interface.h
       > patching file pc/codec_vendor.h
       > patching file pc/jsep_transport.h
       > patching script interpreter paths in build/mac/should_use_hermetic_xcode.py
       > build/mac/should_use_hermetic_xcode.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/9px7zzsfnlmj61yy2fpl6z14w93j05is-python3-3.13.6/bin/python3"
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Updating Autotools / GNU config script to a newer upstream version: ./third_party/nasm/autoconf/helpers/config.sub
       > Updating Autotools / GNU config script to a newer upstream version: ./third_party/breakpad/breakpad/autotools/config.sub
       > Updating Autotools / GNU config script to a newer upstream version: ./third_party/icu/source/config.sub
       > Updating Autotools / GNU config script to a newer upstream version: ./third_party/nasm/autoconf/helpers/config.guess
       > Updating Autotools / GNU config script to a newer upstream version: ./third_party/breakpad/breakpad/autotools/config.guess
       > Updating Autotools / GNU config script to a newer upstream version: ./third_party/icu/source/config.guess
       > Running phase: configurePhase
       > gn flags: use_sysroot=false treat_warnings_as_errors=false use_llvm_libatomic=false rtc_build_examples=false rtc_build_tools=false rtc_use_x11=false rtc_enable_sctp=false rtc_libvpx_build_vp9=true rtc_disable_metrics=true rtc_disable_trace_events=true is_debug=false symbol_level=1 rtc_include_tests=false rtc_enable_protobuf=false rust_sysroot_absolute=\"/nix/store/gk9damd9x216igdrzsi46bz5zxl872j2-rustc-wrapper-1.89.0\" target_os=\"mac\" is_clang=true
       > ERROR at //build/config/compiler/BUILD.gn:1701:15: Could not read file.
       >               "//third_party/llvm-build/Release+Asserts/cr_build_revision",
       >               ^-----------------------------------------------------------
       > I resolved this to "/nix/var/nix/builds/nix-build-signal-webrtc-refs-tags-7204a.drv-0/src/third_party/llvm-build/Release+Asserts/cr_build_revision".
       > See //build/config/BUILDCONFIG.gn:366:3: which caused the file to be included.
       >   "//build/config/compiler:no_exceptions",
       >   ^--------------------------------------
       >
       For full logs, run 'nix log /nix/store/y3a5cp55f4bq5ylhqdfl4wxbbqnxx3bp-signal-webrtc-refs-tags-7204a.drv'.
```

Too late today to continue, but I would appreciate some guidance.
