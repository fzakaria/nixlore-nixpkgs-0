From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lunarvim: mark as broken
Date: Mon, 02 Mar 2026 00:14:38 +0000
Message-ID: <495659.patch.63b776708c74@nixpkgs.nixlore.dev>
In-Reply-To: <495659@nixpkgs.nixlore.dev>
References: <495659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495659/commits/63b776708c74d75c01ff52bfcc52e509f7af1a25
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LunarVim only works with Neovim 0.9.x. Nixpkgs ships 0.11.x now,
which broke vim-illuminate and nvim-treesitter. The project hasn't
had a meaningful update in over a year and there's no fix coming
upstream. Maintainer recommended marking it broken.

Resolves NixOS/nixpkgs#394302
---
 pkgs/by-name/lu/lunarvim/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/lu/lunarvim/package.nix b/pkgs/by-name/lu/lunarvim/package.nix
index 2c430aef7daf..a08c10c3da65 100644
--- a/pkgs/by-name/lu/lunarvim/package.nix
+++ b/pkgs/by-name/lu/lunarvim/package.nix
@@ -145,5 +145,6 @@ stdenv.mkDerivation (finalAttrs: {
     ];
     platforms = lib.platforms.unix;
     mainProgram = "lvim";
+    broken = true; # Incompatible with Neovim >= 0.10; upstream is unmaintained
   };
 })
