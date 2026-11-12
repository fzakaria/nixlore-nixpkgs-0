From: "Bruno Bigras" <24027+bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] router: 1.56.0 -> 2.19.0
Date: Thu, 12 Nov 2026 20:55:06 +0000
Message-ID: <587369.patch.4d9c38d303ce@nixpkgs.nixlore.dev>
In-Reply-To: <587369@nixpkgs.nixlore.dev>
References: <587369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587369/commits/4d9c38d303ce3d2f1f0a01109c0664bf84e8d6ca
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ro/router/package.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ro/router/package.nix b/pkgs/by-name/ro/router/package.nix
index 346923a2412f..c8c0b64605cf 100644
--- a/pkgs/by-name/ro/router/package.nix
+++ b/pkgs/by-name/ro/router/package.nix
@@ -10,20 +10,22 @@
   nix-update-script,
   testers,
   router,
+  rust-jemalloc-sys,
+  zstd,
 }:
 
 rustPlatform.buildRustPackage rec {
   pname = "router";
-  version = "1.56.0";
+  version = "2.19.0";
 
   src = fetchFromGitHub {
     owner = "apollographql";
     repo = "router";
     rev = "v${version}";
-    hash = "sha256-4l9nTbtF8hy2x1fdRhmMKcYxTD6wWKXIfihLTWdtm7U=";
+    hash = "sha256-UtK0x865d5slo+GbRaFwGWrtzkVOFNn0ncMTbH4QqY0=";
   };
 
-  cargoHash = "sha256-1AKYOv7kT60H8x1qmtPqR4Wxq1DxSCDzt+Uv7MRUeaw=";
+  cargoHash = "sha256-2xcWqhlsKOVmuqXZeqrJl/F+3boCFt8DzsxxJtQ20SI=";
 
   nativeBuildInputs = [
     cmake
@@ -33,6 +35,8 @@ rustPlatform.buildRustPackage rec {
 
   buildInputs = [
     elfutils
+    rust-jemalloc-sys
+    zstd
   ];
 
   # The v8 package will try to download a `librusty_v8.a` release at build time to our read-only filesystem
