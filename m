From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] z-lua: use Lua 5.5
Date: Wed, 14 Oct 2026 13:19:12 +0000
Message-ID: <574007.patch.b0936418ef96@nixpkgs.nixlore.dev>
In-Reply-To: <574007@nixpkgs.nixlore.dev>
References: <574007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574007/commits/b0936418ef96950fe5feba0220f894147c987344
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Move z-lua from Lua 5.2 to Lua 5.5. Version 1.8.25 already contains
the upstream fix for Lua 5.5's read-only for-loop variables.

Build the wrapper's LUA_CPATH with getLuaCPath instead of hard-coding
lib/lua/5.2/lfs.so, so the luafilesystem path follows the interpreter
version.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/z-/z-lua/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/z-/z-lua/package.nix b/pkgs/by-name/z-/z-lua/package.nix
index 7609ad13fc1e..fff9fec0a5de 100644
--- a/pkgs/by-name/z-/z-lua/package.nix
+++ b/pkgs/by-name/z-/z-lua/package.nix
@@ -2,7 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  lua52Packages,
+  lua55Packages,
   makeWrapper,
 }:
 
@@ -21,13 +21,13 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [ makeWrapper ];
 
-  buildInputs = [ lua52Packages.lua ];
+  buildInputs = [ lua55Packages.lua ];
 
   installPhase = ''
     runHook preInstall
 
     install -Dm755 z.lua $out/bin/z.lua
-    wrapProgram $out/bin/z.lua --set LUA_CPATH "${lua52Packages.luafilesystem}/lib/lua/5.2/lfs.so" --set _ZL_USE_LFS 1;
+    wrapProgram $out/bin/z.lua --set LUA_CPATH "${lua55Packages.getLuaCPath lua55Packages.luafilesystem}" --set _ZL_USE_LFS 1;
     # Create symlink for backwards compatibility. See: https://github.com/NixOS/nixpkgs/pull/96081
     ln -s $out/bin/z.lua $out/bin/z
 
