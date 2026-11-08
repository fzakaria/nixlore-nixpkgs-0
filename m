From: "nicknb" <nicknb@posteo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gurk-rs: fix build
Date: Sun, 08 Nov 2026 23:46:15 +0000
Message-ID: <585184.patch.74375ee0ec56@nixpkgs.nixlore.dev>
In-Reply-To: <585184@nixpkgs.nixlore.dev>
References: <585184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585184/commits/74375ee0ec56106f04e82d51098e429941bc2b01
X-GitHub-Login: fk29g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Link against system SQLite and SQLcipher.

See: https://github.com/NixOS/nixpkgs/pull/537108 / 44cddf92c4
---
 pkgs/by-name/gu/gurk-rs/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/gu/gurk-rs/package.nix b/pkgs/by-name/gu/gurk-rs/package.nix
index 8e5acb96812b..b744288ade5c 100644
--- a/pkgs/by-name/gu/gurk-rs/package.nix
+++ b/pkgs/by-name/gu/gurk-rs/package.nix
@@ -9,6 +9,8 @@
   writableTmpDirAsHomeHook,
   versionCheckHook,
   nix-update-script,
+  sqlite,
+  sqlcipher,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -35,7 +37,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
     pkg-config
   ];
 
-  buildInputs = [ openssl ];
+  buildInputs = [
+    openssl
+    sqlite
+    sqlcipher
+  ];
 
   env = {
     OPENSSL_NO_VENDOR = true;
