From: "Thomas Gerbet" <thomas.gerbet@enalean.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gitolite: update source
Date: Fri, 10 Oct 2025 12:30:12 +0000
Message-ID: <450664.patch.a58183af1565@nixpkgs.nixlore.dev>
In-Reply-To: <450664@nixpkgs.nixlore.dev>
References: <450664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450664/commits/a58183af156562dc5bc87e9efe099004391cccaa
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream switched to Codeberg.
https://groups.google.com/g/gitolite/c/l93EXDfX0cg/m/Pp5ZtYImAQAJ
---
 pkgs/by-name/gi/gitolite/package.nix | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/gi/gitolite/package.nix b/pkgs/by-name/gi/gitolite/package.nix
index 1b6f70024d9a..2b22cb494190 100644
--- a/pkgs/by-name/gi/gitolite/package.nix
+++ b/pkgs/by-name/gi/gitolite/package.nix
@@ -1,7 +1,7 @@
 {
   stdenv,
   coreutils,
-  fetchFromGitHub,
+  fetchFromGitea,
   git,
   lib,
   makeWrapper,
@@ -10,14 +10,15 @@
   nixosTests,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "gitolite";
   version = "3.6.14";
 
-  src = fetchFromGitHub {
+  src = fetchFromGitea {
+    domain = "codeberg.org";
     owner = "sitaramc";
     repo = "gitolite";
-    rev = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-BwpqvjpHzoypV91W/QReAgiNrmpxZ0IE3W/bpCVO1GE=";
   };
 
@@ -55,7 +56,7 @@ stdenv.mkDerivation rec {
   installPhase = ''
     mkdir -p $out/bin
     perl ./install -to $out/bin
-    echo ${version} > $out/bin/VERSION
+    echo ${finalAttrs.version} > $out/bin/VERSION
   '';
 
   passthru.tests = {
@@ -73,4 +74,4 @@ stdenv.mkDerivation rec {
       maintainers.tomberek
     ];
   };
-}
+})
