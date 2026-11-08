From: "c2fc2f" <contact@c2fc2f.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] matrix-tuwunel: fix build with forced system libraries
Date: Sun, 08 Nov 2026 23:07:58 +0000
Message-ID: <585169.patch.68308e1a9d96@nixpkgs.nixlore.dev>
In-Reply-To: <585169@nixpkgs.nixlore.dev>
References: <585169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585169/commits/68308e1a9d96f33449229915337dcd57ab79015b
X-GitHub-Login: c2fc2f
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/matrix-tuwunel/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/ma/matrix-tuwunel/package.nix b/pkgs/by-name/ma/matrix-tuwunel/package.nix
index a9fab4d30758..9b0c659421ed 100644
--- a/pkgs/by-name/ma/matrix-tuwunel/package.nix
+++ b/pkgs/by-name/ma/matrix-tuwunel/package.nix
@@ -6,6 +6,8 @@
   libredirect,
   bzip2,
   zstd,
+  aws-lc,
+  rust-jemalloc-sys,
   stdenv,
   rocksdb,
   nix-update-script,
@@ -120,7 +122,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
   buildInputs = [
     bzip2
     zstd
+    aws-lc
   ]
+  ++ lib.optional enableJemalloc (rust-jemalloc-sys.override { unprefixed = true; })
   ++ lib.optional enableLiburing liburing;
 
   env = {
