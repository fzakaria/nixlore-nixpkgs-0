From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] simdutf: enable atomic support
Date: Mon, 07 Sep 2026 08:23:08 +0000
Message-ID: <557405.c5567633487@nixpkgs.nixlore.dev>
In-Reply-To: <557405@nixpkgs.nixlore.dev>
References: <557405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557405#issuecomment-5567633487
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`atomic_base64_tests` fails on loongarch64-linux: https://github.com/simdutf/simdutf/issues/1032

Could you submit the following fix to staging-next? I can also do it later today if you prefer.

```diff
diff --git a/pkgs/by-name/si/simdutf/package.nix b/pkgs/by-name/si/simdutf/package.nix
index c63634c7e141..7c6a46dbcd23 100644
--- a/pkgs/by-name/si/simdutf/package.nix
+++ b/pkgs/by-name/si/simdutf/package.nix
@@ -26,7 +26,11 @@ stdenv.mkDerivation (finalAttrs: {
     # Enabling C++20 to get atomic support
     (lib.cmakeFeature "SIMDUTF_CXX_STANDARD" "20")
     (lib.cmakeBool "SIMDUTF_TESTS" finalAttrs.finalPackage.doCheck)
-    (lib.cmakeBool "SIMDUTF_ATOMIC_BASE64_TESTS" finalAttrs.finalPackage.doCheck)
+    (lib.cmakeBool "SIMDUTF_ATOMIC_BASE64_TESTS" (
+      finalAttrs.finalPackage.doCheck
+      # https://github.com/simdutf/simdutf/issues/1032
+      && !stdenv.hostPlatform.isLoongArch64
+    ))
   ];
 
   nativeBuildInputs = [

```
