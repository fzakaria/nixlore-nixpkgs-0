From: "Perchun Pak" <git@perchun.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tabiew: add zstd & sqlcipher to buildInputs
Date: Mon, 09 Nov 2026 22:43:49 +0000
Message-ID: <585747.patch.7e94c72bfc9e@nixpkgs.nixlore.dev>
In-Reply-To: <585747@nixpkgs.nixlore.dev>
References: <585747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585747/commits/7e94c72bfc9e3b1ee2062277d06b87e8714f1e55
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes build failure
---
 pkgs/by-name/ta/tabiew/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ta/tabiew/package.nix b/pkgs/by-name/ta/tabiew/package.nix
index 29e68dc446f3..edb407f57c71 100644
--- a/pkgs/by-name/ta/tabiew/package.nix
+++ b/pkgs/by-name/ta/tabiew/package.nix
@@ -5,6 +5,8 @@
   installShellFiles,
   openssl,
   pkg-config,
+  sqlcipher,
+  zstd,
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "tabiew";
@@ -24,7 +26,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
     pkg-config
   ];
 
-  buildInputs = [ openssl ];
+  buildInputs = [
+    openssl
+    sqlcipher
+    zstd
+  ];
 
   env = {
     OPENSSL_NO_VENDOR = true;
