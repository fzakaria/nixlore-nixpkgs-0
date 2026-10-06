From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/13] z-lua: use lua55Packages
Date: Tue, 06 Oct 2026 00:30:10 +0000
Message-ID: <570680.patch.459d0d3a3b04@nixpkgs.nixlore.dev>
In-Reply-To: <570680@nixpkgs.nixlore.dev>
References: <570680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570680/commits/459d0d3a3b043648ce28ae3d7e3f97f09ce26d94
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Opus 5.5
---
 pkgs/by-name/z-/z-lua/package.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/z-/z-lua/package.nix b/pkgs/by-name/z-/z-lua/package.nix
index 7609ad13fc1e..1c24469bfa7e 100644
--- a/pkgs/by-name/z-/z-lua/package.nix
+++ b/pkgs/by-name/z-/z-lua/package.nix
@@ -2,10 +2,14 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  lua52Packages,
+  lua55Packages,
   makeWrapper,
 }:
 
+let
+  luaPackages = lua55Packages;
+in
+
 stdenv.mkDerivation (finalAttrs: {
   pname = "z-lua";
   version = "1.8.25";
@@ -21,13 +25,13 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [ makeWrapper ];
 
-  buildInputs = [ lua52Packages.lua ];
+  buildInputs = [ luaPackages.lua ];
 
   installPhase = ''
     runHook preInstall
 
     install -Dm755 z.lua $out/bin/z.lua
-    wrapProgram $out/bin/z.lua --set LUA_CPATH "${lua52Packages.luafilesystem}/lib/lua/5.2/lfs.so" --set _ZL_USE_LFS 1;
+    wrapProgram $out/bin/z.lua --set LUA_CPATH "${luaPackages.luafilesystem}/lib/lua/${luaPackages.lua.luaversion}/lfs.so" --set _ZL_USE_LFS 1;
     # Create symlink for backwards compatibility. See: https://github.com/NixOS/nixpkgs/pull/96081
     ln -s $out/bin/z.lua $out/bin/z
 
