From: "Aleksi Hannula" <ahannula4+nixgit@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/18] minimal-bootstrap.lib{gmp,mpc,mpfr}: build with GCC 10
Date: Wed, 25 Feb 2026 18:18:51 +0000
Message-ID: <494106.patch.78fc51f89636@nixpkgs.nixlore.dev>
In-Reply-To: <494106@nixpkgs.nixlore.dev>
References: <494106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494106/commits/78fc51f89636301cbeff41eb1d52613e4b6cbc8b
X-GitHub-Login: Gskartwii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In a previous PR, I mistakenly added them as compiled with gcc-latest.
However, we want to link gcc-latest against these packages.
---
 pkgs/os-specific/linux/minimal-bootstrap/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/os-specific/linux/minimal-bootstrap/default.nix b/pkgs/os-specific/linux/minimal-bootstrap/default.nix
index 4096a1d927ee..c1163fdb5390 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/default.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/default.nix
@@ -287,20 +287,20 @@ lib.makeScope
         heirloom-devtools = callPackage ./heirloom-devtools { tinycc = tinycc-mes; };
 
         libgmp = callPackage ./gcc/gmp.nix {
-          gcc-buildbuild = gcc-latest;
-          gcc = gcc-latest;
+          gcc-buildbuild = gcc10;
+          gcc = gcc10;
           gnumake = gnumake-musl;
           gnutar = gnutar-latest;
         };
 
         libmpc = callPackage ./gcc/mpc.nix {
-          gcc = gcc-latest;
+          gcc = gcc10;
           gnumake = gnumake-musl;
           gnutar = gnutar-latest;
         };
 
         libmpfr = callPackage ./gcc/mpfr.nix {
-          gcc = gcc-latest;
+          gcc = gcc10;
           gnumake = gnumake-musl;
           gnutar = gnutar-latest;
         };
