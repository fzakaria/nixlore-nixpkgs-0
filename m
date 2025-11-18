From: "Ivan Mincik" <ivan.mincik@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] merkaartor: fix build with gdal 3.12
Date: Tue, 18 Nov 2025 19:15:49 +0000
Message-ID: <462971.patch.219f8ef481cf@nixpkgs.nixlore.dev>
In-Reply-To: <462971@nixpkgs.nixlore.dev>
References: <462971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462971/commits/219f8ef481cfb49850632d694ea641452381f1ec
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/merkaartor/package.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/by-name/me/merkaartor/package.nix b/pkgs/by-name/me/merkaartor/package.nix
index f34100339455..11695ea61144 100644
--- a/pkgs/by-name/me/merkaartor/package.nix
+++ b/pkgs/by-name/me/merkaartor/package.nix
@@ -2,6 +2,8 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch,
+
   cmake,
   pkg-config,
   gdal,
@@ -29,6 +31,15 @@ stdenv.mkDerivation rec {
     hash = "sha256-oxLGhIE1qJ9+GOztD1HvrLGRGVO3gyy7Rc6CyzKTFec=";
   };
 
+  patches = [
+    # Fix for GDAL 3.12
+    # https://github.com/openstreetmap/merkaartor/pull/316
+    (fetchpatch {
+      url = "https://github.com/openstreetmap/merkaartor/commit/28cca84e9f5db0aaba87c2084ed32f9677598823.diff";
+      hash = "sha256-so0La5djYhWF6NqLpShWa3vGl5A2jkS3Xwg5Pe1yse4=";
+    })
+  ];
+
   nativeBuildInputs = [
     cmake
     pkg-config
