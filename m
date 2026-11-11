From: "Mike Shaver" <shaver@off.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fermyon-spin: use system zstd, sqlite, and oniguruma
Date: Wed, 11 Nov 2026 15:46:34 +0000
Message-ID: <586779.patch.60529811aede@nixpkgs.nixlore.dev>
In-Reply-To: <586779@nixpkgs.nixlore.dev>
References: <586779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586779/commits/60529811aedebbbd1a6106d9fcf91dbbce5edaf3
X-GitHub-Login: shaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See tracking bugs #570943, #570944, #570940
---
 pkgs/by-name/fe/fermyon-spin/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/fe/fermyon-spin/package.nix b/pkgs/by-name/fe/fermyon-spin/package.nix
index 9ef594610885..387b103ae17e 100644
--- a/pkgs/by-name/fe/fermyon-spin/package.nix
+++ b/pkgs/by-name/fe/fermyon-spin/package.nix
@@ -10,6 +10,9 @@
   installShellFiles,
   testers,
   buildPackages,
+  zstd,
+  oniguruma,
+  sqlite,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -32,8 +35,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ];
 
   buildInputs = [
+    oniguruma
     openssl
+    sqlite
     zlib
+    zstd
   ];
 
   env = {
