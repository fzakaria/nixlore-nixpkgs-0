From: "David Morgan" <djm_uk@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] babashka: statically link libffi
Date: Tue, 03 Nov 2026 17:51:11 +0000
Message-ID: <582764.patch.efc1f12c1749@nixpkgs.nixlore.dev>
In-Reply-To: <582764@nixpkgs.nixlore.dev>
References: <582764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582764/commits/efc1f12c1749ec517a6c20d04117807266cdc63e
X-GitHub-Login: deejayem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/babashka-unwrapped/package.nix | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/pkgs/by-name/ba/babashka-unwrapped/package.nix b/pkgs/by-name/ba/babashka-unwrapped/package.nix
index 5773401eb6ed..f822f30c1a1a 100644
--- a/pkgs/by-name/ba/babashka-unwrapped/package.nix
+++ b/pkgs/by-name/ba/babashka-unwrapped/package.nix
@@ -3,11 +3,21 @@
   stdenv,
   buildGraalvmNativeImage,
   fetchurl,
+  libffiReal,
   writeScript,
   installShellFiles,
   unzip,
   zip,
 }:
+let
+  libffiStatic = libffiReal.overrideAttrs { dontDisableStatic = true; };
+  libffiArchive = "${lib.getLib libffiStatic}/lib/libffi.a";
+  libffiArchiveArgs =
+    if stdenv.hostPlatform.isDarwin then
+      "-H:NativeLinkerOption=-Wl,-force_load,${libffiArchive}"
+    else
+      "-H:NativeLinkerOption=-Wl,--whole-archive,${libffiArchive},--no-whole-archive";
+in
 buildGraalvmNativeImage (finalAttrs: {
   pname = "babashka-unwrapped";
   version = "1.13.229";
@@ -39,11 +49,15 @@ buildGraalvmNativeImage (finalAttrs: {
   extraNativeImageBuildArgs = [
     "-H:+ReportExceptionStackTraces"
     "-H:+SharedArenaSupport"
+    "${libffiArchiveArgs}"
+    "-EBABASHKA_FEATURE_LIBFFI"
     "--no-fallback"
     "--native-image-info"
     "--enable-preview"
   ];
 
+  env.BABASHKA_FEATURE_LIBFFI = "true";
+
   doInstallCheck = true;
 
   installCheckPhase = ''
@@ -55,6 +69,7 @@ buildGraalvmNativeImage (finalAttrs: {
     $out/bin/bb '(prn "bépo àê")' | fgrep 'bépo àê'
     $out/bin/bb '(:out (babashka.process/sh "echo" "ä"))' | fgrep 'ä'
     $out/bin/bb '(into-array [:f])'
+    $out/bin/bb '(babashka.ffi/defcfn c-printf "printf" [:string :&] :int) (c-printf "%s: %.0f\n" "count" 42.0)' | fgrep 'count: 42'
 
     runHook postInstallCheck
   '';
