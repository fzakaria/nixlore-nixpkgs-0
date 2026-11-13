From: "abc12345d" <44512722+abc12345d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fluvio: use system zstd and openssl
Date: Fri, 13 Nov 2026 16:11:22 +0000
Message-ID: <587746.patch.666a22c4ac3b@nixpkgs.nixlore.dev>
In-Reply-To: <587746@nixpkgs.nixlore.dev>
References: <587746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587746/commits/666a22c4ac3bd542c5f47a37c3c3de4b0acf6005
X-GitHub-Login: abc12345d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/fluvio/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/fl/fluvio/package.nix b/pkgs/by-name/fl/fluvio/package.nix
index 8b532086e941..e9aa40a02b09 100644
--- a/pkgs/by-name/fl/fluvio/package.nix
+++ b/pkgs/by-name/fl/fluvio/package.nix
@@ -6,6 +6,9 @@
   kubernetes-helm,
   gitMinimal,
   installShellFiles,
+  pkg-config,
+  zstd,
+  openssl,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -28,6 +31,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
     installShellFiles
     # Needed by build.rs scripts
     gitMinimal
+    pkg-config
+  ];
+
+  buildInputs = [
+    zstd
+    openssl
   ];
 
   cargoBuildFlags = [
