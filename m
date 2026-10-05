From: "Lucas Hoffmann" <lucc@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nvimpager: use lua version from neovim for tests
Date: Mon, 05 Oct 2026 21:22:06 +0000
Message-ID: <570635.patch.ce5c8d608441@nixpkgs.nixlore.dev>
In-Reply-To: <570635@nixpkgs.nixlore.dev>
References: <570635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570635/commits/ce5c8d60844101e6d6375f0a5185a5e17011773f
X-GitHub-Login: lucc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We are loading some lua code of nvimpager inside the busted framework.
This should be done with the same lua version that is actually used at
run time.

This removes the explicit lua 5.1 dependency and should help with efforts
like #570322.
---
 pkgs/by-name/nv/nvimpager/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/nv/nvimpager/package.nix b/pkgs/by-name/nv/nvimpager/package.nix
index 91ecdac77fe8..433b71897ad0 100644
--- a/pkgs/by-name/nv/nvimpager/package.nix
+++ b/pkgs/by-name/nv/nvimpager/package.nix
@@ -7,7 +7,6 @@
   neovim-unwrapped,
   procps,
   scdoc,
-  lua51Packages,
   util-linux,
 }:
 
@@ -41,7 +40,9 @@ stdenv.mkDerivation (finalAttrs: {
 
   doCheck = true;
   nativeCheckInputs = [
-    lua51Packages.busted
+    # we want to use the same version of lua as neovim because we will load
+    # part of the lua code of nvimpager during the tests
+    neovim-unwrapped.lua.pkgs.busted
     ncurses # for tput
     neovim-unwrapped
     procps # for nvim_get_proc() which uses ps(1)
