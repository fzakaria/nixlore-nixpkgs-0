From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnumake42: add dev output
Date: Wed, 21 Jan 2026 12:44:18 +0000
Message-ID: <482268.patch.60d52001203c@nixpkgs.nixlore.dev>
In-Reply-To: <482268@nixpkgs.nixlore.dev>
References: <482268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482268/commits/60d52001203c94484fb5d13e2eee1027b157b6d7
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since by default a .dev output always depends upon the .out output, we
had to avoid a cycle dependency build error by modifying the patch. Th
patch now removes also the `--includedir` argument from the list of
default include dirs embedded in the `bin/make` executable.

Co-Authored-By: Sandro Jaeckel <sandro.jaeckel@gmail.com>
---
 pkgs/by-name/gn/gnumake42/impure-dirs.patch | 8 +++++---
 pkgs/by-name/gn/gnumake42/package.nix       | 1 +
 2 files changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gn/gnumake42/impure-dirs.patch b/pkgs/by-name/gn/gnumake42/impure-dirs.patch
index f6646f1d0126..9828a6a97a84 100644
--- a/pkgs/by-name/gn/gnumake42/impure-dirs.patch
+++ b/pkgs/by-name/gn/gnumake42/impure-dirs.patch
@@ -2,12 +2,14 @@ diff -rc read.c read.c
 *** read.c	2006-03-17 15:24:20.000000000 +0100
 --- read.c	2007-05-24 17:16:31.000000000 +0200
 ***************
-*** 99,107 ****
---- 99,109 ----
+*** 97,107 ****
+--- 97,109 ----
+    This is defined as a placeholder.  */
+ # define INCLUDEDIR "."
   #endif
++ #if 0
       INCLUDEDIR,
   #ifndef _AMIGA
-+ #if 0    
       "/usr/gnu/include",
       "/usr/local/include",
       "/usr/include",
diff --git a/pkgs/by-name/gn/gnumake42/package.nix b/pkgs/by-name/gn/gnumake42/package.nix
index 05499df0fa9c..a3373153b9d0 100644
--- a/pkgs/by-name/gn/gnumake42/package.nix
+++ b/pkgs/by-name/gn/gnumake42/package.nix
@@ -37,6 +37,7 @@ stdenv.mkDerivation rec {
 
   outputs = [
     "out"
+    "dev"
     "man"
     "info"
   ];
