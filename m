From: "Fiona Behrens" <me@kloenk.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wpaperd: add rust-jemalloc-sys as buildinput
Date: Sun, 19 Oct 2025 12:09:29 +0000
Message-ID: <453518.patch.dc7e3c0c7d06@nixpkgs.nixlore.dev>
In-Reply-To: <453518@nixpkgs.nixlore.dev>
References: <453518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453518/commits/dc7e3c0c7d06ef9f70a8c1256c755cacaf020a13
X-GitHub-Login: kloenk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add jemalloc-sys as build input to fix build on 16k page size
platforms.
---
 pkgs/by-name/wp/wpaperd/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/wp/wpaperd/package.nix b/pkgs/by-name/wp/wpaperd/package.nix
index 921e6abc113e..2814bcec78e4 100644
--- a/pkgs/by-name/wp/wpaperd/package.nix
+++ b/pkgs/by-name/wp/wpaperd/package.nix
@@ -9,6 +9,7 @@
   dav1d,
   installShellFiles,
   scdoc,
+  rust-jemalloc-sys,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -34,6 +35,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     libGL
     libxkbcommon
     dav1d
+    rust-jemalloc-sys
   ];
 
   buildFeatures = [
