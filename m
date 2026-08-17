From: "sterni" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hedgewars: apply compatibility patch for ffmpeg 9
Date: Mon, 17 Aug 2026 21:37:47 +0000
Message-ID: <553724.patch.e1dc3fac9d3a@nixpkgs.nixlore.dev>
In-Reply-To: <553724@nixpkgs.nixlore.dev>
References: <553724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553724/commits/e1dc3fac9d3ae9e9c60fc7f1723b6ea9f1f0081f
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yank patch from ArchLinux's package which allows building with ffmpeg 9.
---
 pkgs/by-name/he/hedgewars/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/he/hedgewars/package.nix b/pkgs/by-name/he/hedgewars/package.nix
index 8676d7bad743..8973ae91498d 100644
--- a/pkgs/by-name/he/hedgewars/package.nix
+++ b/pkgs/by-name/he/hedgewars/package.nix
@@ -9,6 +9,7 @@
   libglut,
   lib,
   fetchurl,
+  fetchpatch,
   cmake,
   pkg-config,
   lua5_1,
@@ -51,6 +52,14 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-xcGHfAuuE1THXSuVJ7b5qfeemZMuXQix9vfeFwgGYTA=";
   };
 
+  patches = [
+    (fetchpatch {
+      name = "hedgewars-ffmpeg-9.patch";
+      url = "https://gitlab.archlinux.org/archlinux/packaging/packages/hedgewars/-/raw/1b03bb9764d38fa6020552174676a9e024d8b18e/ffmpeg-9.patch?inline=false";
+      hash = "sha256-J8W8WvQgcteKoUUVDxBINVhMzmec+UuWWltKZ2aq9Go=";
+    })
+  ];
+
   nativeBuildInputs = [
     cmake
     pkg-config
