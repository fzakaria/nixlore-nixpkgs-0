From: =?utf-8?q?Christian_K=C3=B6gler?= <ck3d@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "sherpa-onnx: fix darwin runtime linking to onnxruntime"
Date: Thu, 28 May 2026 13:42:07 +0000
Message-ID: <525210.patch.9e6f41c70394@nixpkgs.nixlore.dev>
In-Reply-To: <525210@nixpkgs.nixlore.dev>
References: <525210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525210/commits/9e6f41c703940a2983baa073a55c24895ca80a80
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 9ccaa6cd7c745d21c0918b0c9723fdcf44cadb94.
---
 pkgs/by-name/sh/sherpa-onnx/package.nix | 8 --------
 1 file changed, 8 deletions(-)

diff --git a/pkgs/by-name/sh/sherpa-onnx/package.nix b/pkgs/by-name/sh/sherpa-onnx/package.nix
index bc584ff8a08f..b09d89265c8b 100644
--- a/pkgs/by-name/sh/sherpa-onnx/package.nix
+++ b/pkgs/by-name/sh/sherpa-onnx/package.nix
@@ -191,10 +191,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   doCheck = true;
 
-  preCheck = lib.optionalString stdenv.hostPlatform.isDarwin ''
-    export DYLD_FALLBACK_LIBRARY_PATH=${lib.getLib onnxruntime}/lib
-  '';
-
   # Use ctest directly because the default `make check` target includes clang-tidy.
   checkPhase = ''
     runHook preCheck
@@ -206,10 +202,6 @@ stdenv.mkDerivation (finalAttrs: {
     mkdir -p $python
     cp -r ../sherpa-onnx/python/sherpa_onnx $python/
     rm $out/lib/_sherpa_onnx*.so
-    ${lib.optionalString stdenv.hostPlatform.isDarwin ''
-      install_name_tool -add_rpath ${lib.getLib onnxruntime}/lib \
-        $python/sherpa_onnx/lib/_sherpa_onnx*.so
-    ''}
   '';
 
   passthru = {
