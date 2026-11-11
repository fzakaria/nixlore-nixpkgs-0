From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] exult: add 1.12 releases to metainfo
Date: Wed, 11 Nov 2026 21:49:21 +0000
Message-ID: <586923.patch.7ebd0c9201b4@nixpkgs.nixlore.dev>
In-Reply-To: <586923@nixpkgs.nixlore.dev>
References: <586923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586923/commits/7ebd0c9201b432ae5b9b906bfac64ade666030aa
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ex/exult/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/ex/exult/package.nix b/pkgs/by-name/ex/exult/package.nix
index 44013bde1444..3f5f0720d1b7 100644
--- a/pkgs/by-name/ex/exult/package.nix
+++ b/pkgs/by-name/ex/exult/package.nix
@@ -8,6 +8,7 @@
   autoconf-archive,
   autoreconfHook,
   bison,
+  fetchpatch2,
   fetchzip,
   flex,
   fluidsynth,
@@ -55,6 +56,12 @@ stdenv.mkDerivation (finalAttrs: {
   patches = [
     ./bundled-mods.patch
     ./game-data-in-home.patch
+    (fetchpatch2 {
+      url = "https://github.com/exult/exult/commit/6baa6d252fdbc9212b09e59b95c4838b7e3e63c3.patch?full_index=1";
+      hash = "sha256-424sACGG8rZpBZjtBvINZwEwG2w3FpcyJDi0Qy3zWrQ=";
+      includes = [ "desktop/*.metainfo.xml" ];
+      name = "metainfo-add-1.12-releases.patch";
+    })
   ];
 
   postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
