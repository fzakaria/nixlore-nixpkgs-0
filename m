From: "Farid Zakaria" <farid.m.zakaria@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] starpls: 0.1.21 -> 0.1.22+db21a
Date: Sun, 10 Aug 2025 20:31:51 +0000
Message-ID: <432618.patch.c9970bdb9274@nixpkgs.nixlore.dev>
In-Reply-To: <432618@nixpkgs.nixlore.dev>
References: <432618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432618/commits/c9970bdb92744028f338990fa99741a1a16cc03c
X-GitHub-Login: fzakaria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/by-name/st/starpls/package.nix | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/st/starpls/package.nix b/pkgs/by-name/st/starpls/package.nix
index 1fc220fdb04c..190132b18cc1 100644
--- a/pkgs/by-name/st/starpls/package.nix
+++ b/pkgs/by-name/st/starpls/package.nix
@@ -7,17 +7,16 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "starpls";
-  version = "0.1.21";
+  version = "0.1.22-unstable-2025-12-30";
 
   src = fetchFromGitHub {
     owner = "withered-magic";
     repo = "starpls";
-    # https://github.com/withered-magic/starpls/commit/96ef5d0548748745756c421960e0ebb5cfbef963
-    rev = "96ef5d0548748745756c421960e0ebb5cfbef963";
-    hash = "sha256-PymdSITGeSxKwcLnsJPKc73E8VDS8SSRBRRNQSKvnbU=";
+    rev = "db21acd3cb24893315dd601484c7d40689589e9a";
+    hash = "sha256-t9kdpBKyGM61CKhtfO5urVVzyKpL0bX0pZuf0djDdCw=";
   };
 
-  cargoHash = "sha256-yovv8ox7TtSOxGW+YKYr/ED4cq7P7T7vSqoXBFhFGb4=";
+  cargoHash = "sha256-5xYfQRm7U7sEQiJEfjaLznoXUxHsxnLmIEA/OxTkjFg=";
 
   nativeBuildInputs = [
     protobuf
@@ -31,7 +30,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
     tests.version = testers.testVersion {
       package = finalAttrs.finalPackage;
       command = "starpls version";
-      version = "v${finalAttrs.version}";
+      version = "v${
+        lib.strings.substring 0 (builtins.stringLength finalAttrs.version - 6) finalAttrs.version
+      }";
     };
   };
 
