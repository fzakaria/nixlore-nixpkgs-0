From: "Tom van Dijk" <18gatenmaker6@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rogue: fix build with GCC 15
Date: Mon, 12 Jan 2026 20:31:13 +0000
Message-ID: <479474.patch.28d69d29455b@nixpkgs.nixlore.dev>
In-Reply-To: <479474@nixpkgs.nixlore.dev>
References: <479474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479474/commits/28d69d29455bcfeaeb196d7b8d29a0419bb03431
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/NixOS/nixpkgs/issues/475479
---
 pkgs/by-name/ro/rogue/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ro/rogue/package.nix b/pkgs/by-name/ro/rogue/package.nix
index 67209409c59b..475ea4f3534f 100644
--- a/pkgs/by-name/ro/rogue/package.nix
+++ b/pkgs/by-name/ro/rogue/package.nix
@@ -20,6 +20,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [ ncurses5 ];
 
+  env.NIX_CFLAGS_COMPILE = "-std=gnu17";
+
   meta = {
     homepage = "http://rogue.rogueforge.net/rogue-5-4/";
     description = "Final version of the original Rogue game developed for the UNIX operating system";
