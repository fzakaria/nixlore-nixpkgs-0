From: "Marc Jakobi" <marc@jakobi.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] luaPackages.{readline,image-nvim}: use `lib.licenses`
Date: Mon, 25 May 2026 20:43:15 +0000
Message-ID: <524190.patch.05e636d93045@nixpkgs.nixlore.dev>
In-Reply-To: <524190@nixpkgs.nixlore.dev>
References: <524190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524190/commits/05e636d930453d43786cf2f2db3c53d9e96d65f5
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/lua-modules/image-nvim/default.nix | 2 +-
 pkgs/development/lua-modules/readline/default.nix   | 3 ++-
 2 files changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/lua-modules/image-nvim/default.nix b/pkgs/development/lua-modules/image-nvim/default.nix
index b4dee69fee8b..a62c5d33acf7 100644
--- a/pkgs/development/lua-modules/image-nvim/default.nix
+++ b/pkgs/development/lua-modules/image-nvim/default.nix
@@ -30,6 +30,6 @@ buildLuarocksPackage rec {
     homepage = "https://github.com/3rd/image.nvim";
     description = "🖼️ Bringing images to Neovim.";
     maintainers = with lib.maintainers; [ SuperSandro2000 ];
-    license.fullName = "MIT";
+    license = lib.licenses.mit;
   };
 }
diff --git a/pkgs/development/lua-modules/readline/default.nix b/pkgs/development/lua-modules/readline/default.nix
index ef2a04267fe2..83a983ca2833 100644
--- a/pkgs/development/lua-modules/readline/default.nix
+++ b/pkgs/development/lua-modules/readline/default.nix
@@ -1,6 +1,7 @@
 {
   buildLuarocksPackage,
   fetchurl,
+  lib,
   luaAtLeast,
   luaOlder,
   luaposix,
@@ -39,7 +40,7 @@ buildLuarocksPackage {
   meta = {
     homepage = "https://pjb.com.au/comp/lua/readline.html";
     description = "Interface to the readline library";
-    license.fullName = "MIT/X11";
+    license = lib.licenses.mit;
     broken = (luaOlder "5.1") || (luaAtLeast "5.5");
   };
 }
