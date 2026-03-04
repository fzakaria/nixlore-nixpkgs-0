From: =?utf-8?q?Martin_Ha=CC=88cker?= <spamfaenger@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pgloader: Downgrade sbcl to 2.4.6 to fix build
Date: Wed, 04 Mar 2026 14:36:13 +0000
Message-ID: <496575.patch.776527cee7a9@nixpkgs.nixlore.dev>
In-Reply-To: <496575@nixpkgs.nixlore.dev>
References: <496575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496575/commits/776527cee7a9832f617d4b44212a20b39bcf286f
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Stable also has 2.5.10 which would also work, but unstable has already
removed that version.
---
 pkgs/by-name/pg/pgloader/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pg/pgloader/package.nix b/pkgs/by-name/pg/pgloader/package.nix
index 753560fefbe1..c99e51af5cca 100644
--- a/pkgs/by-name/pg/pgloader/package.nix
+++ b/pkgs/by-name/pg/pgloader/package.nix
@@ -5,7 +5,7 @@
   fetchFromGitHub,
   installShellFiles,
   makeWrapper,
-  sbcl,
+  sbcl_2_4_6,
   sqlite,
   freetds,
   libzip,
@@ -42,7 +42,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
-    sbcl
+    sbcl_2_4_6
     cacert
     sqlite
     sphinx
