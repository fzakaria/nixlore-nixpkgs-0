From: "fliiiix" <fliiiix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hyperscan & python3Packages.hyperscan PCRE2 support
Date: Fri, 21 Aug 2026 19:25:08 +0000
Message-ID: <553417.c5374292570@nixpkgs.nixlore.dev>
In-Reply-To: <553417@nixpkgs.nixlore.dev>
References: <553417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/553417#issuecomment-5374292570
X-GitHub-Login: fliiiix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I looked into this option and it seems to me using `vectorscan` at least prebuilt by nix is not really expected to it would need some changes in the python-hyperscan cmake 

See: https://github.com/darvid/python-hyperscan/blob/main/CMakeLists.txt#L529C1-L534C8

If provided just with the pre-built `vectorscan` from nix pkgs it fails to find `libchimera.a`.

(And im not sure if using `vectorscan` even is a good enough replacement)

This is the current patch and if time permits i will try to patch the CMake enough to get it to build.

```
-- a/pkgs/development/python-modules/hyperscan/default.nix
+++ b/pkgs/development/python-modules/hyperscan/default.nix
@@ -7,17 +7,16 @@
   cmake,
   ninja,
   pathspec,
-  pcre,
   scikit-build-core,
   pytestCheckHook,
   pytest-mock,
+  vectorscan,
 }:
 let
   lib-deps = symlinkJoin {
-    name = "hyperscan-static-deps";
+    name = "vectorscan-static-deps";
     paths = [
-      (pkgs.hyperscan.override { withStatic = true; })
-      (pcre.overrideAttrs { dontDisableStatic = 0; }).out
+      (vectorscan.override { enableShared = false; })
     ];
   };
 in
@@ -34,8 +33,8 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-jIDUfl6ReWvypfWecM8hReux6YxzXSsLCFU3AO97xUY=";
   };

-  env.CMAKE_ARGS = lib.toString [
-    (lib.cmakeFeature "HS_SRC_ROOT" pkgs.hyperscan.src.outPath)
+  cmakeFlags = [
+    (lib.cmakeFeature "HS_SRC_ROOT" vectorscan.src.outPath)
     (lib.cmakeFeature "HS_BUILD_LIB_ROOT" "${lib-deps}/lib")
   ];
```
