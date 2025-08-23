From: "Jasi" <normalc@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ruby: remove `fetchFromSavannah` fetcher with files from autoconf
Date: Sat, 23 Aug 2025 00:15:55 +0000
Message-ID: <436023.patch.7efb80dccb21@nixpkgs.nixlore.dev>
In-Reply-To: <436023@nixpkgs.nixlore.dev>
References: <436023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436023/commits/7efb80dccb21bc93e093da4c0b79d09b158be6d4
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-developed-by: Philip Taron <philip.taron@gmail.com>
---
 pkgs/development/interpreters/ruby/config.nix  | 8 --------
 pkgs/development/interpreters/ruby/default.nix | 7 ++-----
 2 files changed, 2 insertions(+), 13 deletions(-)
 delete mode 100644 pkgs/development/interpreters/ruby/config.nix

diff --git a/pkgs/development/interpreters/ruby/config.nix b/pkgs/development/interpreters/ruby/config.nix
deleted file mode 100644
index c4f3160d1602..000000000000
--- a/pkgs/development/interpreters/ruby/config.nix
+++ /dev/null
@@ -1,8 +0,0 @@
-# Ruby >= 2.1.0 tries to download config.{guess,sub}
-{ fetchFromSavannah }:
-
-fetchFromSavannah {
-  repo = "config";
-  rev = "576c839acca0e082e536fd27568b90a446ce5b96";
-  sha256 = "11bjngchjhj0qq0ppp8c37rfw0yhp230nvhs2jvlx15i9qbf56a0";
-}
diff --git a/pkgs/development/interpreters/ruby/default.nix b/pkgs/development/interpreters/ruby/default.nix
index 2da00e48ef31..007d5cb0e524 100644
--- a/pkgs/development/interpreters/ruby/default.nix
+++ b/pkgs/development/interpreters/ruby/default.nix
@@ -4,7 +4,6 @@
   lib,
   fetchurl,
   fetchpatch,
-  fetchFromSavannah,
   zlib,
   gdbm,
   ncurses,
@@ -38,7 +37,6 @@ let
   op = lib.optional;
   ops = lib.optionals;
   opString = lib.optionalString;
-  config = import ./config.nix { inherit fetchFromSavannah; };
   rubygems = import ./rubygems {
     inherit
       stdenv
@@ -74,7 +72,6 @@ let
           lib,
           fetchurl,
           fetchpatch,
-          fetchFromSavannah,
           rubygemsSupport ? true,
           zlib,
           zlibSupport ? true,
@@ -229,10 +226,10 @@ let
             cp -r ${rubygems}/lib/rubygems* $sourceRoot/lib
           '';
 
+          # Ruby >= 2.1.0 tries to download config.{guess,sub}; copy it from autoconf instead.
           postPatch = ''
             sed -i configure.ac -e '/config.guess/d'
-            cp --remove-destination ${config}/config.guess tool/
-            cp --remove-destination ${config}/config.sub tool/
+            cp --remove-destination ${autoconf}/share/autoconf/build-aux/config.{guess,sub} tool/
           '';
 
           configureFlags = [
