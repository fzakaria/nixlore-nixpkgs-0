From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zaparoo: use system SQLite
Date: Sun, 22 Nov 2026 17:44:45 +0000
Message-ID: <591793.patch.15ccc0e4a163@nixpkgs.nixlore.dev>
In-Reply-To: <591793@nixpkgs.nixlore.dev>
References: <591793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591793/commits/15ccc0e4a163a5e5242b3e58f32a2f7ee23fb7bc
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use Nixpkgs SQLite instead of bundled SQLite for Zaparoo.

Assisted-by: Pi (gpt-6.2-sol)
---
 pkgs/by-name/za/zaparoo/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/za/zaparoo/package.nix b/pkgs/by-name/za/zaparoo/package.nix
index 672e6d7ab738..d8d50a767589 100644
--- a/pkgs/by-name/za/zaparoo/package.nix
+++ b/pkgs/by-name/za/zaparoo/package.nix
@@ -13,6 +13,7 @@
   libusb1,
   libnfc,
   libpulseaudio,
+  sqlite,
 }:
 
 buildGoModule (finalAttrs: {
@@ -45,6 +46,7 @@ buildGoModule (finalAttrs: {
   subPackages = [ (if stdenv.hostPlatform.isDarwin then "cmd/mac" else "cmd/linux") ];
 
   tags = [
+    "libsqlite3"
     "netgo"
     "osusergo"
     "sqlite_omit_load_extension"
@@ -64,7 +66,10 @@ buildGoModule (finalAttrs: {
     pkg-config
   ];
 
-  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
+  buildInputs = [
+    sqlite
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
     libusb1
     libnfc
   ];
