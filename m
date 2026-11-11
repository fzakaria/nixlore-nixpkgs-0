From: "Marc Bornand" <dev.mbornand@systemb.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bitbox: fix build by adding missing dependency
Date: Wed, 11 Nov 2026 14:21:20 +0000
Message-ID: <586744.patch.3325e8a03de0@nixpkgs.nixlore.dev>
In-Reply-To: <586744@nixpkgs.nixlore.dev>
References: <586744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586744/commits/3325e8a03de0e1b648c2643df2fcf23ca83a4799
X-GitHub-Login: mBornand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Part of: #570939 (libgit2)
Part of: #570940 (sqlite)
---
 pkgs/by-name/bi/bitbox/breez-sdk-spark.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/bi/bitbox/breez-sdk-spark.nix b/pkgs/by-name/bi/bitbox/breez-sdk-spark.nix
index fe22ec9ab421..10533188d8c1 100644
--- a/pkgs/by-name/bi/bitbox/breez-sdk-spark.nix
+++ b/pkgs/by-name/bi/bitbox/breez-sdk-spark.nix
@@ -5,6 +5,8 @@
   rustPlatform,
   pkg-config,
   protobuf,
+  libgit2,
+  sqlite,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -29,6 +31,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
     protobuf
   ];
 
+  buildInputs = [
+    libgit2
+    sqlite
+  ];
+
   cargoBuildFlags = [
     "-p"
     "breez-sdk-bindings"
