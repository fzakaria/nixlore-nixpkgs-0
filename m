From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] jenkins: Use stdenvNoCC instead of stdenv to build package
Date: Wed, 12 Nov 2025 21:37:09 +0000
Message-ID: <461051.patch.a43903b36c8d@nixpkgs.nixlore.dev>
In-Reply-To: <461051@nixpkgs.nixlore.dev>
References: <461051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461051/commits/a43903b36c8d3ecb952ce98aebf61285eda2fbd9
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A C compiler is not needed in order to build Jenkins. So use stdenvNoCC
instead.

Signed-off-by: Felix Singer <felixsinger@posteo.net>
---
 pkgs/by-name/je/jenkins/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/je/jenkins/package.nix b/pkgs/by-name/je/jenkins/package.nix
index c0e4d591da6c..f8e534041458 100644
--- a/pkgs/by-name/je/jenkins/package.nix
+++ b/pkgs/by-name/je/jenkins/package.nix
@@ -1,6 +1,6 @@
 {
   lib,
-  stdenv,
+  stdenvNoCC,
   fetchurl,
   common-updater-scripts,
   coreutils,
@@ -16,7 +16,7 @@
   curl,
 }:
 
-stdenv.mkDerivation (finalAttrs: {
+stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "jenkins";
   version = "2.528.1";
 
@@ -44,7 +44,7 @@ stdenv.mkDerivation (finalAttrs: {
     tests = { inherit (nixosTests) jenkins jenkins-cli; };
 
     updateScript = writeScript "update.sh" ''
-      #!${stdenv.shell}
+      #!${stdenvNoCC.shell}
       set -o errexit
       PATH=${
         lib.makeBinPath [
