From: "Paul Meyer" <katexochen0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] disorderfs: 0.5.11 -> 0.6.2
Date: Wed, 15 Apr 2026 10:26:25 +0000
Message-ID: <510250.patch.f6d9dae1def1@nixpkgs.nixlore.dev>
In-Reply-To: <510250@nixpkgs.nixlore.dev>
References: <510250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510250/commits/f6d9dae1def126fe30f87a22750d19ccb919b30d
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Paul Meyer <katexochen0@gmail.com>
---
 pkgs/by-name/di/disorderfs/package.nix | 17 ++++++++++-------
 1 file changed, 10 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/di/disorderfs/package.nix b/pkgs/by-name/di/disorderfs/package.nix
index 45c081f5d0bf..48f79c65e24a 100644
--- a/pkgs/by-name/di/disorderfs/package.nix
+++ b/pkgs/by-name/di/disorderfs/package.nix
@@ -1,20 +1,23 @@
 {
   lib,
   stdenv,
-  fetchurl,
+  fetchFromGitLab,
   pkg-config,
-  fuse,
+  fuse3,
   attr,
   asciidoc-full,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "disorderfs";
-  version = "0.5.11";
+  version = "0.6.2";
 
-  src = fetchurl {
-    url = "http://http.debian.net/debian/pool/main/d/disorderfs/disorderfs_${finalAttrs.version}.orig.tar.bz2";
-    sha256 = "sha256-KqAMKVUykCgVdNyjacZjpVXqVdeob76v0iOuSd4TNIY=";
+  src = fetchFromGitLab {
+    domain = "salsa.debian.org";
+    owner = "reproducible-builds";
+    repo = "disorderfs";
+    tag = finalAttrs.version;
+    hash = "sha256-1ehGbNYbOewnDrQ1JhozKMvfVaCH7sDCxrD0dvwAfw0=";
   };
 
   nativeBuildInputs = [
@@ -23,7 +26,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
-    fuse
+    fuse3
     attr
   ];
 
