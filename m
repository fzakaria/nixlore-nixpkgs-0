From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/18] coin3d: enable strictDeps and structuredAttrs
Date: Sun, 06 Dec 2026 15:12:48 +0000
Message-ID: <598343.patch.099f4e4dad93@nixpkgs.nixlore.dev>
In-Reply-To: <598343@nixpkgs.nixlore.dev>
References: <598343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598343/commits/099f4e4dad93077ad31b135bc10400842ad09aad
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/coin3d/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/co/coin3d/package.nix b/pkgs/by-name/co/coin3d/package.nix
index 53ddd4675f9a..0621d1949064 100644
--- a/pkgs/by-name/co/coin3d/package.nix
+++ b/pkgs/by-name/co/coin3d/package.nix
@@ -42,6 +42,9 @@ stdenv.mkDerivation (finalAttrs: {
     ./set-have-glu.patch
   ];
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [ cmake ];
 
   buildInputs = [
@@ -71,6 +74,11 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "GLU_RUNTIME_LINKING" false)
   ];
 
+  # coin-config runs on the build platform
+  postFixup = ''
+    patchShebangs --build $out/bin/coin-config
+  '';
+
   meta = {
     homepage = "https://github.com/coin3d/coin";
     description = "High-level, retained-mode toolkit for effective 3D graphics development";
