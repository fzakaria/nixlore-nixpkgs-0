From: "Antoine du Hamel" <duhamelantoine1995@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] uvwasi: enable `structuredAttrs`, `strictDeps`, and multiple outputs
Date: Sun, 06 Sep 2026 14:39:25 +0000
Message-ID: <560569.patch.bda34026b7a0@nixpkgs.nixlore.dev>
In-Reply-To: <560569@nixpkgs.nixlore.dev>
References: <560569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560569/commits/bda34026b7a0d6df8cc4c26d189648424da3dda9
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/uv/uvwasi/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/uv/uvwasi/package.nix b/pkgs/by-name/uv/uvwasi/package.nix
index 5194fdc7ab07..c3b85b5c8308 100644
--- a/pkgs/by-name/uv/uvwasi/package.nix
+++ b/pkgs/by-name/uv/uvwasi/package.nix
@@ -22,6 +22,9 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-+vz/qTMRRDHV1VE4nny9vYYtarZHk1xoM4EZiah3jnY=";
   };
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   patches = [
     # FIXME: remove when included in a release
     (fetchpatch2 {
@@ -38,6 +41,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   outputs = [
     "out"
+    "dev"
   ];
 
   nativeBuildInputs = [
