From: "misuzu" <bakalolka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qsv: fix build with sys libs
Date: Sun, 08 Nov 2026 18:35:50 +0000
Message-ID: <585039.patch.cff11b5b3b9f@nixpkgs.nixlore.dev>
In-Reply-To: <585039@nixpkgs.nixlore.dev>
References: <585039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585039/commits/cff11b5b3b9f26b5b84dd72ed2215417e1ac58be
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qs/qsv/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/qs/qsv/package.nix b/pkgs/by-name/qs/qsv/package.nix
index 8b3aeb330a73..4df9ffc6d1fb 100644
--- a/pkgs/by-name/qs/qsv/package.nix
+++ b/pkgs/by-name/qs/qsv/package.nix
@@ -5,6 +5,8 @@
   lib,
   pkg-config,
   rustPlatform,
+  aws-lc,
+  rust-jemalloc-sys,
   sqlite,
   zstd,
   cmake,
@@ -47,6 +49,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   cargoHash = "sha256-Pm4VilMxVcm/BiZ3dZw3YJnhSsdrcmu4oSz7y1WiijM=";
 
   buildInputs = [
+    aws-lc
+    rust-jemalloc-sys
     file
     sqlite
     zstd
