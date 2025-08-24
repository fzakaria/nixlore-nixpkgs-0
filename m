From: "isabel" <isabel@isabelroses.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] npins: remove explicit dependency on nix
Date: Sun, 24 Aug 2025 11:50:39 +0000
Message-ID: <436447.patch.b8a35d1d1534@nixpkgs.nixlore.dev>
In-Reply-To: <436447@nixpkgs.nixlore.dev>
References: <436447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436447/commits/b8a35d1d1534f2cbbb3c757613c8599dbef0d9b3
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

from what i can see other packages that depend on nix don't seem to add
it to the PATH but rather assume you have nix already in your PATH.

e.g.
https://github.com/NixOS/nixpkgs/blob/20075955deac2583bb12f07151c2df830ef346b4/pkgs/by-name/nv/nvd/package.nix
https://github.com/NixOS/nixpkgs/blob/20075955deac2583bb12f07151c2df830ef346b4/pkgs/by-name/li/lix-diff/package.nix
https://github.com/NixOS/nixpkgs/blob/20075955deac2583bb12f07151c2df830ef346b4/pkgs/tools/package-management/nix-prefetch-scripts/default.nix#L49
---
 pkgs/by-name/np/npins/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/np/npins/package.nix b/pkgs/by-name/np/npins/package.nix
index f7614a447257..8d10fcab54b5 100644
--- a/pkgs/by-name/np/npins/package.nix
+++ b/pkgs/by-name/np/npins/package.nix
@@ -5,14 +5,12 @@
   makeWrapper,
 
   # runtime dependencies
-  nix, # for nix-prefetch-url
   nix-prefetch-git,
   git, # for git ls-remote
 }:
 
 let
   runtimePath = lib.makeBinPath [
-    nix
     nix-prefetch-git
     git
   ];
