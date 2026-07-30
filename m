From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] collada-dom: add missing dependencies
Date: Thu, 30 Jul 2026 15:31:56 +0000
Message-ID: <547434.patch.523c7be54a4c@nixpkgs.nixlore.dev>
In-Reply-To: <547434@nixpkgs.nixlore.dev>
References: <547434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547434/commits/523c7be54a4cfc716f9b51825420e777677706b7
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

to avoid building the vendored ones in dom/external-libs
---
 pkgs/by-name/co/collada-dom/package.nix | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/co/collada-dom/package.nix b/pkgs/by-name/co/collada-dom/package.nix
index 685f01304dba..8e2af01b70d2 100644
--- a/pkgs/by-name/co/collada-dom/package.nix
+++ b/pkgs/by-name/co/collada-dom/package.nix
@@ -4,9 +4,14 @@
   fetchFromGitHub,
   cmake,
   boost,
+  bzip2,
   libxml2,
   minizip,
+  pkg-config,
+  pcre-cpp,
   readline,
+  uriparser,
+  zlib,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -27,13 +32,20 @@ stdenv.mkDerivation (finalAttrs: {
     ln -s $out/include/*/* $out/include
   '';
 
-  nativeBuildInputs = [ cmake ];
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ];
 
   buildInputs = [
     boost
+    bzip2
     libxml2
     minizip
+    pcre-cpp
     readline
+    uriparser
+    zlib
   ];
 
   meta = {
