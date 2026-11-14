From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] en-croissant: fix darwin build
Date: Sat, 14 Nov 2026 16:36:12 +0000
Message-ID: <588261.patch.524dc619e743@nixpkgs.nixlore.dev>
In-Reply-To: <588261@nixpkgs.nixlore.dev>
References: <588261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588261/commits/524dc619e7438a1ec09dba12f718a71c6ef75e33
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/en/en-croissant/package.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/en/en-croissant/package.nix b/pkgs/by-name/en/en-croissant/package.nix
index 19881600152f..f6e88e45cbb3 100644
--- a/pkgs/by-name/en/en-croissant/package.nix
+++ b/pkgs/by-name/en/en-croissant/package.nix
@@ -18,6 +18,7 @@
   openssl,
   webkitgtk_4_1,
   gst_all_1,
+  zstd,
 
   nix-update-script,
 }:
@@ -75,7 +76,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ++ lib.optionals stdenv.hostPlatform.isLinux [ wrapGAppsHook3 ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [ makeBinaryWrapper ];
 
-  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
+  buildInputs = [
+    zstd
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
     openssl
     webkitgtk_4_1
 
@@ -85,6 +89,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
     gst_all_1.gst-plugins-bad
   ];
 
+  # vite resolves localhost during the frontend build
+  __darwinAllowLocalNetworking = true;
+
   doCheck = false; # many scoring tests fail
 
   postInstall = lib.optionalString stdenv.hostPlatform.isDarwin ''
