From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] catch2_3: refactor
Date: Mon, 16 Nov 2026 17:57:44 +0000
Message-ID: <589110.patch.3e7c3650539a@nixpkgs.nixlore.dev>
In-Reply-To: <589110@nixpkgs.nixlore.dev>
References: <589110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589110/commits/3e7c3650539a81c2f3f453108b3969a338ea48da
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use cmake* functions mostly to make the finalAttrs.doCheck condition nicer.

Refactor NIX_CFLAGS_COMPILE in a way that doesn't clobber - just in case
we need more flags in the future based on conditions that aren't mutually
exclusive.
---
 pkgs/by-name/ca/catch2_3/package.nix | 30 ++++++++++++++++------------
 1 file changed, 17 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/ca/catch2_3/package.nix b/pkgs/by-name/ca/catch2_3/package.nix
index 1331669ee390..e4998df4de05 100644
--- a/pkgs/by-name/ca/catch2_3/package.nix
+++ b/pkgs/by-name/ca/catch2_3/package.nix
@@ -33,25 +33,29 @@ stdenv.mkDerivation (finalAttrs: {
   hardeningDisable = [ "trivialautovarinit" ];
 
   cmakeFlags = [
-    "-DCATCH_DEVELOPMENT_BUILD=ON"
-    "-DCATCH_BUILD_TESTING=${if finalAttrs.doCheck then "ON" else "OFF"}"
-    "-DCATCH_ENABLE_WERROR=OFF"
+    (lib.cmakeBool "CATCH_DEVELOPMENT_BUILD" true)
+    (lib.cmakeBool "CATCH_BUILD_TESTING" finalAttrs.doCheck)
+    (lib.cmakeBool "CATCH_ENABLE_WERROR" false)
   ]
   ++ lib.optionals (stdenv.cc.isClang && finalAttrs.doCheck) [
     # test has a faulty path normalization technique that won't work in
     # our darwin/LLVM build environment https://github.com/catchorg/Catch2/issues/1691
-    "-DCMAKE_CTEST_ARGUMENTS=-E;ApprovalTests"
+    (lib.cmakeFeature "CMAKE_CTEST_ARGUMENTS" "-E;ApprovalTests")
   ];
 
-  env =
-    lib.optionalAttrs stdenv.hostPlatform.isx86_32 {
-      # Tests fail on x86_32 if compiled with x87 floats: https://github.com/catchorg/Catch2/issues/2796
-      NIX_CFLAGS_COMPILE = "-msse2 -mfpmath=sse";
-    }
-    // lib.optionalAttrs (stdenv.hostPlatform.isRiscV || stdenv.hostPlatform.isAarch32) {
-      # Build failure caused by -Werror: https://github.com/catchorg/Catch2/issues/2808
-      NIX_CFLAGS_COMPILE = "-Wno-error=cast-align";
-    };
+  env = {
+    NIX_CFLAGS_COMPILE = toString (
+      lib.optionals stdenv.hostPlatform.isx86_32 [
+        # Tests fail on x86_32 if compiled with x87 floats: https://github.com/catchorg/Catch2/issues/2796
+        "-msse2"
+        "-mfpmath=sse"
+      ]
+      ++ lib.optionals (stdenv.hostPlatform.isRiscV || stdenv.hostPlatform.isAarch32) [
+        # Build failure caused by -Werror: https://github.com/catchorg/Catch2/issues/2808
+        "-Wno-error=cast-align"
+      ]
+    );
+  };
 
   doCheck = true;
 
