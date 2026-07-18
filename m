From: "Samiser" <github@me.samiser.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] cutter: 2.4.1 -> 2.5.0
Date: Sat, 18 Jul 2026 16:45:11 +0000
Message-ID: <543269.patch.2622575c3da8@nixpkgs.nixlore.dev>
In-Reply-To: <543269@nixpkgs.nixlore.dev>
References: <543269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543269/commits/2622575c3da8f4d6b50bcf987500ff5be5b84e6c
X-GitHub-Login: samiser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Remove fix-shiboken6-type-index-case.patch, it's included upstream in 2.5.0.
---
 pkgs/by-name/cu/cutter/package.nix | 13 ++-----------
 1 file changed, 2 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/cu/cutter/package.nix b/pkgs/by-name/cu/cutter/package.nix
index 3da5d1f86b02..4872bb232346 100644
--- a/pkgs/by-name/cu/cutter/package.nix
+++ b/pkgs/by-name/cu/cutter/package.nix
@@ -1,7 +1,6 @@
 {
   lib,
   fetchFromGitHub,
-  fetchpatch2,
   stdenv,
   # for passthru.plugins
   pkgs,
@@ -19,24 +18,16 @@
 let
   cutter = stdenv.mkDerivation rec {
     pname = "cutter";
-    version = "2.4.1";
+    version = "2.5.0";
 
     src = fetchFromGitHub {
       owner = "rizinorg";
       repo = "cutter";
       rev = "v${version}";
-      hash = "sha256-fNOznaFzWJ4Dve9U1+E4xPaznnyxae2jHNaBCdJzDyQ=";
+      hash = "sha256-dnVbtAp7TorPQx4qdK43L2pXMcnWvOYjhRC3MJBrAmM=";
       fetchSubmodules = true;
     };
 
-    patches = [
-      (fetchpatch2 {
-        name = "fix-shiboken6-type-index-case.patch";
-        url = "https://github.com/rizinorg/cutter/commit/07fea9c772dc573588dc2e5771f0740ee1883738.patch?full_index=1";
-        hash = "sha256-/C/s+Ui5F7MCxbzbChQ5Tv/oUHUQxXmk9xOnNI80xwQ=";
-      })
-    ];
-
     nativeBuildInputs = [
       cmake
       pkg-config
