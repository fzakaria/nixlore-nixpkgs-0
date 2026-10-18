From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] icr: pin crystal 1.20
Date: Sun, 18 Oct 2026 02:19:11 +0000
Message-ID: <575465.patch.9bdaf8230255@nixpkgs.nixlore.dev>
In-Reply-To: <575465@nixpkgs.nixlore.dev>
References: <575465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575465/commits/9bdaf8230255f6126df1be1d831cf1d8e14fa144
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ic/icr/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ic/icr/package.nix b/pkgs/by-name/ic/icr/package.nix
index 05da4a2b55b9..9a3d6c5bd636 100644
--- a/pkgs/by-name/ic/icr/package.nix
+++ b/pkgs/by-name/ic/icr/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   fetchFromGitHub,
-  crystal,
+  crystal_1_20,
   shards,
   makeWrapper,
   pkg-config,
@@ -12,7 +12,7 @@
   zlib,
 }:
 
-crystal.buildCrystalPackage rec {
+crystal_1_20.buildCrystalPackage rec {
   pname = "icr";
   version = "0.9.0";
 
@@ -45,7 +45,7 @@ crystal.buildCrystalPackage rec {
     wrapProgram $out/bin/icr \
       --prefix PATH : ${
         lib.makeBinPath [
-          crystal
+          crystal_1_20
           shards
           which
         ]
