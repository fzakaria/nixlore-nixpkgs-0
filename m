From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rustical: drop unused openssl, vendor aws-lc and sqlite
Date: Mon, 05 Oct 2026 22:20:50 +0000
Message-ID: <570646.patch.ed12ced64993@nixpkgs.nixlore.dev>
In-Reply-To: <570646@nixpkgs.nixlore.dev>
References: <570646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570646/commits/ed12ced649931c44c6a87b3370140af50cc61b14
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

upstream dropped openssl in https://github.com/lennart-k/rustical/commit/d51af8ef707d6a3976ed4d1f83b14839d10482c2.
instead, provide our nixpkgs aws-lc for use with aws-lc-sys and sqlite
for libsqlite3-sys.
---
 pkgs/by-name/ru/rustical/package.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ru/rustical/package.nix b/pkgs/by-name/ru/rustical/package.nix
index 7ac19b18afb1..3c0f88ec7122 100644
--- a/pkgs/by-name/ru/rustical/package.nix
+++ b/pkgs/by-name/ru/rustical/package.nix
@@ -3,7 +3,8 @@
   rustPlatform,
   fetchFromGitHub,
   pkg-config,
-  openssl,
+  aws-lc,
+  sqlite,
   cacert,
   nixosTests,
 }:
@@ -24,10 +25,14 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   nativeBuildInputs = [ pkg-config ];
 
-  buildInputs = [ openssl ];
+  buildInputs = [
+    aws-lc
+    sqlite
+  ];
 
   env = {
-    OPENSSL_NO_VENDOR = true;
+    AWS_LC_SYS_USE_SYSTEM = true;
+    LIBSQLITE3_SYS_USE_PKG_CONFIG = true;
     SSL_CERT_FILE = "${cacert}/etc/ssl/certs/ca-bundle.crt";
   };
 
