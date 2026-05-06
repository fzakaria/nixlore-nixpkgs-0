From: "Xiangyan Sun" <wishstudio@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gummi: fix build with gcc15
Date: Wed, 06 May 2026 18:09:48 +0000
Message-ID: <517393.patch.f5e7ad054487@nixpkgs.nixlore.dev>
In-Reply-To: <517393@nixpkgs.nixlore.dev>
References: <517393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517393/commits/f5e7ad054487b5edafbd19dd28619c847ec54e4c
X-GitHub-Login: wishstudio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gu/gummi/package.nix | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gu/gummi/package.nix b/pkgs/by-name/gu/gummi/package.nix
index fb2c52c5262d..700fc22ee346 100644
--- a/pkgs/by-name/gu/gummi/package.nix
+++ b/pkgs/by-name/gu/gummi/package.nix
@@ -1,7 +1,8 @@
 {
   lib,
   stdenv,
-  pkgs,
+  fetchFromGitHub,
+  fetchDebianPatch,
   glib,
   gtk3,
   gtksourceview3,
@@ -18,13 +19,23 @@ stdenv.mkDerivation (finalAttrs: {
   version = "0.8.3";
   pname = "gummi";
 
-  src = pkgs.fetchFromGitHub {
+  src = fetchFromGitHub {
     owner = "alexandervdm";
     repo = "gummi";
     rev = finalAttrs.version;
     sha256 = "sha256-71n71KjLmICp4gznd27NlbyA3kayje3hYk/cwkOXEO0=";
   };
 
+  patches = [
+    (fetchDebianPatch {
+      pname = "gummi";
+      version = "0.8.3+really0.8.3";
+      debianRevision = "6";
+      patch = "0002-build-with-gcc-15.patch";
+      hash = "sha256-YNOVgZHJIVy7y60FOZRI8N8qxoOkUsResLo0PNZ0dkY=";
+    })
+  ];
+
   nativeBuildInputs = [
     pkg-config
     intltool
