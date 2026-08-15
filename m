From: "Mae PUGIN" <48982737+mornepousse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] coin3d: link zlib instead of dlopening it at runtime
Date: Sat, 15 Aug 2026 17:59:00 +0000
Message-ID: <553049.patch.1379e7c66ac7@nixpkgs.nixlore.dev>
In-Reply-To: <553049@nixpkgs.nixlore.dev>
References: <553049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553049/commits/1379e7c66ac776fedda5b3d64f6a6f145b726c25
X-GitHub-Login: mornepousse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5)
---
 pkgs/by-name/co/coin3d/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/co/coin3d/package.nix b/pkgs/by-name/co/coin3d/package.nix
index e6631df9b49d..bb5c757b40a8 100644
--- a/pkgs/by-name/co/coin3d/package.nix
+++ b/pkgs/by-name/co/coin3d/package.nix
@@ -8,6 +8,7 @@
   libGLU,
   libx11,
   expat,
+  zlib,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -28,11 +29,15 @@ stdenv.mkDerivation (finalAttrs: {
     libGL
     libGLU
     expat
+    zlib
   ]
   ++ lib.optional stdenv.hostPlatform.isLinux libx11;
 
   cmakeFlags = [
     (lib.cmakeBool "USE_EXTERNAL_EXPAT" true)
+    # Coin dlopens zlib by bare name at runtime otherwise, which never resolves
+    # on NixOS, so gzip-compressed VRML (.wrz) silently fails to load.
+    (lib.cmakeBool "ZLIB_RUNTIME_LINKING" false)
   ];
 
   meta = {
