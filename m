From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] hydra-builder: fix forced system libraries
Date: Tue, 03 Nov 2026 18:23:01 +0000
Message-ID: <582777.patch.43f1e5c37120@nixpkgs.nixlore.dev>
In-Reply-To: <582777@nixpkgs.nixlore.dev>
References: <582777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582777/commits/43f1e5c37120511143a2e2b17328d92fb2d633dc
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hy/hydra-builder/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/hy/hydra-builder/package.nix b/pkgs/by-name/hy/hydra-builder/package.nix
index ec1a5e6e0cb7..4cc269132746 100644
--- a/pkgs/by-name/hy/hydra-builder/package.nix
+++ b/pkgs/by-name/hy/hydra-builder/package.nix
@@ -5,6 +5,10 @@
   pkg-config,
   protobuf,
   rust-jemalloc-sys,
+  zstd,
+  aws-lc,
+  xz,
+  sqlite,
   withOtel ? false,
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -29,6 +33,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
   buildInputs = [
     protobuf
     rust-jemalloc-sys
+    zstd
+    aws-lc
+    xz
+    sqlite
   ];
 
   # The unit tests spin up a PostgreSQL instance, which is not available in the
