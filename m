From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] global: fix build with GCC 15
Date: Wed, 18 Mar 2026 03:34:11 +0000
Message-ID: <500914.patch.9c66b0decc81@nixpkgs.nixlore.dev>
In-Reply-To: <500914@nixpkgs.nixlore.dev>
References: <500914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500914/commits/9c66b0decc8167b9746988eb162aafe0d4dce620
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gl/global/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/gl/global/package.nix b/pkgs/by-name/gl/global/package.nix
index f75b648a1776..43a1630067ef 100644
--- a/pkgs/by-name/gl/global/package.nix
+++ b/pkgs/by-name/gl/global/package.nix
@@ -1,5 +1,6 @@
 {
   fetchurl,
+  fetchpatch2,
   lib,
   stdenv,
   libtool,
@@ -24,6 +25,15 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-9uf9C2iu0pLoW7aGYWuvZVHVyUJK3N3KEdgIujGMsyA=";
   };
 
+  patches = [
+    # Fix for GCC 15 / C23, which interprets empty function parameter lists as
+    # having no parameters instead of an unspecified signature.
+    (fetchpatch2 {
+      url = "https://src.fedoraproject.org/rpms/global/raw/5a1ababa270e571f3133c03edcdb0e65f95e763f/f/libdb-dbpanic-function-pointers.patch";
+      hash = "sha256-o8u90h8ufF0Yr049fR9iMba+xq1tHXeiPdrHFSZMir0=";
+    })
+  ];
+
   nativeBuildInputs = [
     libtool
     makeWrapper
