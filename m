From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 089/100] zfp: add bitStreamWordSize option
Date: Tue, 09 Jun 2026 00:30:53 +0000
Message-ID: <529715.patch.4e173311cfdb@nixpkgs.nixlore.dev>
In-Reply-To: <529715@nixpkgs.nixlore.dev>
References: <529715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529715/commits/4e173311cfdbd993173cc69a83067847a7349510
X-GitHub-Login: W1Z44RD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Opt-in (default 64) bitstream word size. Only injects the cmake flag
when non-default, so existing consumers are unaffected; the uint64-only
regression test is excluded for smaller word sizes.

Assisted-by: claude-code with claude-opus-4-8[1m]-high
---
 pkgs/by-name/zf/zfp/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/zf/zfp/package.nix b/pkgs/by-name/zf/zfp/package.nix
index 12a0ce57d6b9..2a25bb109ffa 100644
--- a/pkgs/by-name/zf/zfp/package.nix
+++ b/pkgs/by-name/zf/zfp/package.nix
@@ -10,6 +10,7 @@
   stdenv,
   config,
   testers,
+  bitStreamWordSize ? 64,
   enableCfp ? true,
   enableCuda ? config.cudaSupport,
   enableFortran ? builtins.elem stdenv.hostPlatform.system gfortran.meta.platforms,
@@ -70,6 +71,7 @@ effectiveStdenv.mkDerivation (finalAttrs: {
 
   cmakeFlags = [
   ]
+  ++ lib.optional (bitStreamWordSize != 64) "-DZFP_BIT_STREAM_WORD_SIZE=${toString bitStreamWordSize}"
   ++ lib.optional enableCfp "-DBUILD_CFP=ON"
   ++ lib.optional enableCuda "-DZFP_WITH_CUDA=ON"
   ++ lib.optional enableFortran "-DBUILD_ZFORP=ON"
@@ -79,6 +81,11 @@ effectiveStdenv.mkDerivation (finalAttrs: {
 
   doCheck = true;
 
+  # the testzfp regression test only supports the default 64-bit bitstream word
+  preCheck = lib.optionalString (bitStreamWordSize != 64) ''
+    checkFlagsArray+=(ARGS="--exclude-regex testzfp")
+  '';
+
   passthru.tests = {
     cmake-config = testers.hasCmakeConfigModules {
       moduleNames = [ "zfp" ];
