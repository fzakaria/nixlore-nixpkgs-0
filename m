From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fsnav: fix build
Date: Sat, 14 Nov 2026 16:46:26 +0000
Message-ID: <588267.patch.e7ef4741ba88@nixpkgs.nixlore.dev>
In-Reply-To: <588267@nixpkgs.nixlore.dev>
References: <588267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588267/commits/e7ef4741ba8860beb77d937efeec42e11c973121
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fs/fsnav/package.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/fs/fsnav/package.nix b/pkgs/by-name/fs/fsnav/package.nix
index 9f23761b157d..85a6d1f2e357 100644
--- a/pkgs/by-name/fs/fsnav/package.nix
+++ b/pkgs/by-name/fs/fsnav/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch,
   pkg-config,
   freetype,
   libpng,
@@ -10,7 +11,6 @@
   libGLU,
   freeglut,
 }:
-
 stdenv.mkDerivation (finalAttrs: {
   pname = "fsnav";
   version = "0.1";
@@ -22,6 +22,14 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-Bt1QRqtJkVFR1uMzmB3OUyqyzUyJdQyQdbMOfMyWJOc=";
   };
 
+  patches = [
+    # fix build with gcc 16
+    (fetchpatch {
+      url = "https://github.com/jtsiomb/fsnav/commit/9d7f955eb3a0bdc15774162f275036245943cde1.patch";
+      hash = "sha256-7wPoSwP7fQ3Jfs/kk7FVVi+4JxyWhQFnoJ3mgdn2La8=";
+    })
+  ];
+
   nativeBuildInputs = [
     pkg-config
   ];
