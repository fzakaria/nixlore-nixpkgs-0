From: "Marien Zwart" <marien.zwart@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 074/100] mailcap: use new upstream source
Date: Sat, 07 Nov 2026 14:47:42 +0000
Message-ID: <584522.patch.079bc666388f@nixpkgs.nixlore.dev>
In-Reply-To: <584522@nixpkgs.nixlore.dev>
References: <584522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584522/commits/079bc666388f526a352d957078c3b77ecad67123
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The old url no longer works, and https://releases.pagure.org/mailcap/
says "This repository has been migrated to
https://github.com/InfrastructureServices/mailcap". This means builds
with substituters (cache.nixos.org) disabled fail.

The new repository does not have release tarballs, but its latest tag
has the same content as the previous tarball. Use that as source, and
update homepage and updateScript.

Unfortunately even though the contents of the tag match the tarball we
previously used, our hash does (because we previously hashed the
compressed tarball), so this change causes rebuilds.

(cherry picked from commit f3e7030994d4d7e78c7862a06d8135c092973f6a)
---
 pkgs/by-name/ma/mailcap/package.nix | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ma/mailcap/package.nix b/pkgs/by-name/ma/mailcap/package.nix
index aa234c7471c8..61014916a4f3 100644
--- a/pkgs/by-name/ma/mailcap/package.nix
+++ b/pkgs/by-name/ma/mailcap/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   stdenv,
-  fetchurl,
+  fetchFromGitHub,
   nixosTests,
 
   # updater
@@ -17,9 +17,11 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "mailcap";
   version = "2.1.54";
 
-  src = fetchurl {
-    url = "https://releases.pagure.org/mailcap/mailcap-${finalAttrs.version}.tar.xz";
-    hash = "sha256-mkAyIC/A0rCFj0GxZzianP5SrCTsKC5kebkHZTGd4RM=";
+  src = fetchFromGitHub {
+    owner = "InfrastructureServices";
+    repo = "mailcap";
+    tag = "r${lib.replaceString "." "-" finalAttrs.version}";
+    hash = "sha256-tiyYiYKSB4UJRh+OZOvBDSF/VDyIIFA95H63qxFyc5g=";
   };
 
   installPhase = ''
@@ -45,7 +47,7 @@ stdenv.mkDerivation (finalAttrs: {
         nix-update
       ]
     }:$PATH
-    VERSION="$(git ls-remote --tags --sort="v:refname" https://pagure.io/mailcap.git | \
+    VERSION="$(git ls-remote --tags --sort="v:refname" https://github.com/InfrastructureServices/mailcap | \
       awk '{ print $2 }' | \
       grep "refs/tags/r" | \
       sed -E -e "s,refs/tags/r(.*)$,\1," -e "s/-/./g" | \
@@ -58,7 +60,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = {
     description = "Helper application and MIME type associations for file types";
-    homepage = "https://pagure.io/mailcap";
+    homepage = "https://github.com/InfrastructureServices/mailcap";
     license = lib.licenses.mit;
     maintainers = [ ];
     platforms = lib.platforms.all;
