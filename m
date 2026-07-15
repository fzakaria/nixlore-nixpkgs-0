From: "Eman Resu" <elevenaka11@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] trivial-builders: partially apply hasPrefix calls
Date: Wed, 15 Jul 2026 02:09:40 +0000
Message-ID: <542035.patch.4379e9a0d400@nixpkgs.nixlore.dev>
In-Reply-To: <542035@nixpkgs.nixlore.dev>
References: <542035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542035/commits/4379e9a0d400fbd93f992cdcbe0e17deb95ec133
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These run a check for the prefix being a path every time, so partially
applying them improves performance.
---
 pkgs/build-support/trivial-builders/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/trivial-builders/default.nix b/pkgs/build-support/trivial-builders/default.nix
index b49bc5f8b9c2..792806ddda9b 100644
--- a/pkgs/build-support/trivial-builders/default.nix
+++ b/pkgs/build-support/trivial-builders/default.nix
@@ -19,6 +19,7 @@ let
     isList
     foldl'
     ;
+  hasRootPrefix = hasPrefix "/";
 in
 
 rec {
@@ -140,7 +141,7 @@ rec {
           ;
         destination =
           assert
-            (destination != "" -> (lib.hasPrefix "/" destination && destination != "/"))
+            (destination != "" -> (hasRootPrefix destination && destination != "/"))
             || throw ''
               destination must be an absolute path, relative to the derivation's out path,
               got '${destination}' instead.
@@ -571,7 +572,7 @@ rec {
         ...
       }:
       assert
-        (stripPrefix != "" -> (hasPrefix "/" stripPrefix && stripPrefix != "/"))
+        (stripPrefix != "" -> (hasRootPrefix stripPrefix && stripPrefix != "/"))
         || throw ''
           stripPrefix must be either an empty string (disable stripping behavior), or relative path prefixed with /.
 
