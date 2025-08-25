From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: signal-desktop-bin: deprecate?
Date: Mon, 25 Aug 2025 20:20:29 +0000
Message-ID: <436458.c3221622804@nixpkgs.nixlore.dev>
In-Reply-To: <436458@nixpkgs.nixlore.dev>
References: <436458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/436458#issuecomment-3221622804
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Gliczy I was able to get signal-sqlcipher to build on darwin (patch attached below) but I did fail to get webrtc to build, because it tries to build something with a linux cross compiler with errors like this:

```log:
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: -j14 webrtc
[1/2575] CXX obj/rtc_base/checks/checks.o
FAILED: obj/rtc_base/checks/checks.o
aarch64-linux-gnu-g++ -MD -MF obj/rtc_base/checks/checks.o.d -DUSE_UDEV -DUSE_AURA=1 -DUSE_GLIB=1 -DUSE_OZONE=1 -D__STDC_CONSTANT_MACROS -D__STDC_FORMAT_MACROS -D_FORTIFY_SOURCE=2 -D_FILE_OFFSET_BITS=64 -D_>
/bin/sh: aarch64-linux-gnu-g++: command not found
[2/2575] CXX obj/third_party/abseil-cpp/absl/base/base/cycleclock.o
FAILED: obj/third_party/abseil-cpp/absl/base/base/cycleclock.o
aarch64-linux-gnu-g++ -MD -MF obj/third_party/abseil-cpp/absl/base/base/cycleclock.o.d -DUSE_UDEV -DUSE_AURA=1 -DUSE_GLIB=1 -DUSE_OZONE=1 -D_FILE_OFFSET_BITS=64 -D_LARGEFILE_SOURCE -D_LARGEFILE64_SOURCE -D_>
/bin/sh: aarch64-linux-gnu-g++: command not found
```

I don't yet understand why that is, does that ring any bells for you perhaps?

This is my current patch, which so far seems fairly manageable:

```diff
diff --git a/pkgs/by-name/si/signal-desktop/package.nix b/pkgs/by-name/si/signal-desktop/package.nix
index 8f1b51c813c6..8eac41285943 100644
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
index 5c4e316c4300..1c5c7071a4c6 100644
--- a/pkgs/by-name/si/signal-desktop/signal-sqlcipher.nix
+++ b/pkgs/by-name/si/signal-desktop/signal-sqlcipher.nix
@@ -8,7 +8,26 @@
   cargo,
   dump_syms,
   python3,
+  xcodebuild,
+  buildPackages,
+  runCommand,
 }:
+let
+  # Currently stdenv sets CC/LD/AR/etc environment variables to program names
+  # instead of absolute paths. If we add cctools to nativeBuildInputs, that
+  # would shadow stdenv’s bintools and potentially break other parts of the
+  # build. The correct behavior is to use absolute paths, and there is a PR for
+  # that, see https://github.com/NixOS/nixpkgs/pull/314920. As a temporary
+  # workaround, we use only a single program we need (and that is not part of
+  # the stdenv).
+  darwin-cctools-only-libtool =
+    # Would be nice to have onlyExe builder similar to onlyBin…
+    runCommand "darwin-cctools-only-libtool" { cctools = lib.getBin buildPackages.cctools; } ''
+      mkdir -p "$out/bin"
+      ln -s "$cctools/bin/libtool" "$out/bin/libtool"
+    '';
+
+in
 stdenv.mkDerivation (finalAttrs: {
   pname = "node-sqlcipher";
   version = "2.1.0";
@@ -41,6 +60,10 @@ stdenv.mkDerivation (finalAttrs: {
     cargo
     dump_syms
     python3
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    xcodebuild
+    darwin-cctools-only-libtool
   ];
 
   buildPhase = ''
@@ -71,6 +94,6 @@ stdenv.mkDerivation (finalAttrs: {
       # deps/sqlcipher
       bsd3
     ];
-    platforms = lib.platforms.linux;
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
   };
 })
diff --git a/pkgs/by-name/si/signal-desktop/webrtc.nix b/pkgs/by-name/si/signal-desktop/webrtc.nix
index 26c387438f6b..4a0aefafb9bd 100644
--- a/pkgs/by-name/si/signal-desktop/webrtc.nix
+++ b/pkgs/by-name/si/signal-desktop/webrtc.nix
@@ -11,6 +11,7 @@
   writeShellScriptBin,
   gclient2nix,
   rustc,
+  xcodebuild,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -34,11 +35,16 @@ stdenv.mkDerivation (finalAttrs: {
 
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
 
-  postPatch = ''
+  postPatch = lib.optionals stdenv.hostPlatform.isLinux ''
     substituteInPlace build/toolchain/linux/BUILD.gn \
       --replace-fail 'toolprefix = "aarch64-linux-gnu-"' 'toolprefix = ""'
     patchShebangs build/mac/should_use_hermetic_xcode.py
@@ -90,6 +96,6 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/SignalApp/webrtc";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ ];
-    platforms = lib.platforms.linux;
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
   };
 })
```
