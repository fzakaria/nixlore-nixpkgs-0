From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vale-ls: add missing `zstd` depend
Date: Sat, 17 Oct 2026 20:32:39 +0000
Message-ID: <575384.patch.652667185f37@nixpkgs.nixlore.dev>
In-Reply-To: <575384@nixpkgs.nixlore.dev>
References: <575384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575384/commits/652667185f3720299c0c48bce3599262c83b748a
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without the change the build fails in `staging` as:

> The system library `libzstd` required by crate `zstd-sys` was not found.
---
 pkgs/by-name/va/vale-ls/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/va/vale-ls/package.nix b/pkgs/by-name/va/vale-ls/package.nix
index d9483b7966b2..b1507d67487f 100644
--- a/pkgs/by-name/va/vale-ls/package.nix
+++ b/pkgs/by-name/va/vale-ls/package.nix
@@ -6,6 +6,7 @@
   rustPlatform,
   pkg-config,
   openssl,
+  zstd,
   vale,
 }:
 
@@ -28,6 +29,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   buildInputs = [
     openssl
+    zstd
   ];
 
   checkFlags = [
