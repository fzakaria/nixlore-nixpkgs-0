From: "thesn10" <38666407+thesn10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] trunk-ng: fix build with system zstd
Date: Fri, 13 Nov 2026 14:39:11 +0000
Message-ID: <587711.patch.17e13d84c97f@nixpkgs.nixlore.dev>
In-Reply-To: <587711@nixpkgs.nixlore.dev>
References: <587711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587711/commits/17e13d84c97f6a3015b2e553756446c5222f9066
X-GitHub-Login: thesn10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cause: zstd-sys needs a system libzstd since #537108 made cargoSetupHook force system libraries, and the package did not provide one.

Fix: add zstd to buildInputs (pkg-config is already present).

Assisted-by: Claude Code (claude-sonnet-5-5)
---
 pkgs/by-name/tr/trunk-ng/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/tr/trunk-ng/package.nix b/pkgs/by-name/tr/trunk-ng/package.nix
index 30a972d2d14a..8d05f51bfcee 100644
--- a/pkgs/by-name/tr/trunk-ng/package.nix
+++ b/pkgs/by-name/tr/trunk-ng/package.nix
@@ -6,6 +6,7 @@
   pkg-config,
   openssl,
   libiconv,
+  zstd,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -24,9 +25,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
     if stdenv.hostPlatform.isDarwin then
       [
         libiconv
+        zstd
       ]
     else
-      [ openssl ];
+      [
+        openssl
+        zstd
+      ];
 
   # requires network
   checkFlags = [ "--skip=tools::tests::download_and_install_binaries" ];
