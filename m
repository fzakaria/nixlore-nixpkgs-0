From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] sse2neon: modernize
Date: Mon, 03 Nov 2025 21:52:19 +0000
Message-ID: <458263.patch.e3df16395a06@nixpkgs.nixlore.dev>
In-Reply-To: <458263@nixpkgs.nixlore.dev>
References: <458263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458263/commits/e3df16395a0621655f2f88a45e0265dde985e2d0
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Marcin Serwin <marcin@serwin.dev>
---
 pkgs/by-name/bl/blender/package.nix  |  2 +-
 pkgs/by-name/ss/sse2neon/package.nix | 18 ++++++------------
 2 files changed, 7 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/bl/blender/package.nix b/pkgs/by-name/bl/blender/package.nix
index 25d6eb947682..8645982537e9 100644
--- a/pkgs/by-name/bl/blender/package.nix
+++ b/pkgs/by-name/bl/blender/package.nix
@@ -207,7 +207,7 @@ stdenv'.mkDerivation (finalAttrs: {
   ++ lib.optional stdenv.cc.isClang "-DPYTHON_LINKFLAGS=" # Clang doesn't support "-export-dynamic"
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     "-DLIBDIR=/does-not-exist"
-    "-DSSE2NEON_INCLUDE_DIR=${sse2neon}/lib"
+    "-DSSE2NEON_INCLUDE_DIR=${sse2neon}/include"
   ];
 
   preConfigure = ''
diff --git a/pkgs/by-name/ss/sse2neon/package.nix b/pkgs/by-name/ss/sse2neon/package.nix
index da6664d70869..7b4420e62f82 100644
--- a/pkgs/by-name/ss/sse2neon/package.nix
+++ b/pkgs/by-name/ss/sse2neon/package.nix
@@ -1,7 +1,6 @@
 {
   lib,
   fetchFromGitHub,
-  pkg-config,
   stdenv,
 }:
 
@@ -16,19 +15,14 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-vb9k+KjiGodVngza0R18LjfPTlsqFbzqXZqefm6KHj0=";
   };
 
-  postPatch = ''
-    # remove warning about gcc < 10
-    substituteInPlace sse2neon.h --replace-fail "#warning \"GCC versions" "// "
-  '';
+  doCheck = true;
+
+  installPhase = ''
+    runHook preInstall
 
-  nativeBuildInputs = [ pkg-config ];
+    install -Dm644 sse2neon.h $out/include/sse2neon.h
 
-  dontInstall = true;
-  # use postBuild instead of installPhase, because the build
-  # in itself doesn't produce any ($out) output
-  postBuild = ''
-    mkdir -p $out/lib
-    install -m444 sse2neon.h $out/lib/
+    runHook postInstall
   '';
 
   meta = {
