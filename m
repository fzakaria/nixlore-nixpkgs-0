From: "Eman Resu" <elevenaka11@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] runCommandWith: move default lists to higher scope
Date: Wed, 15 Jul 2026 02:09:34 +0000
Message-ID: <542035.patch.3bd37f85e2b9@nixpkgs.nixlore.dev>
In-Reply-To: <542035@nixpkgs.nixlore.dev>
References: <542035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542035/commits/3bd37f85e2b936bd9a018dafd037446de2760464
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Saves some memory.
---
 pkgs/build-support/trivial-builders/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/trivial-builders/default.nix b/pkgs/build-support/trivial-builders/default.nix
index d69c5f484959..a5ea92735963 100644
--- a/pkgs/build-support/trivial-builders/default.nix
+++ b/pkgs/build-support/trivial-builders/default.nix
@@ -62,6 +62,8 @@ rec {
     let
       # prevent infinite recursion for the default stdenv value
       defaultStdenv = stdenv;
+      defaultPassAsFile = [ "buildCommand" ];
+      removedNames = [ "passAsFile" ];
     in
     {
       # which stdenv to use, defaults to a stdenv with a C compiler, pkgs.stdenv
@@ -79,7 +81,7 @@ rec {
       {
         enableParallelBuilding = true;
         inherit buildCommand name;
-        passAsFile = [ "buildCommand" ] ++ (derivationArgs.passAsFile or [ ]);
+        passAsFile = defaultPassAsFile ++ (derivationArgs.passAsFile or [ ]);
       }
       // {
         ${if !derivationArgs ? meta then "pos" else null} =
@@ -93,7 +95,7 @@ rec {
         ${if runLocal then "preferLocalBuild" else null} = true;
         ${if runLocal then "allowSubstitutes" else null} = false;
       }
-      // removeAttrs derivationArgs [ "passAsFile" ]
+      // removeAttrs derivationArgs removedNames
     );
 
   # Docs in doc/build-helpers/trivial-build-helpers.chapter.md
