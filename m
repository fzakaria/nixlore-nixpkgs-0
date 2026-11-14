From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lrcget: fix darwin build
Date: Sat, 14 Nov 2026 21:52:12 +0000
Message-ID: <588369.patch.0bbf83cdc55c@nixpkgs.nixlore.dev>
In-Reply-To: <588369@nixpkgs.nixlore.dev>
References: <588369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588369/commits/0bbf83cdc55c007655a00af128229aee1fea66ce
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/lr/lrcget/package.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/lr/lrcget/package.nix b/pkgs/by-name/lr/lrcget/package.nix
index c5c2e6ef74b0..c76e9d1cc944 100644
--- a/pkgs/by-name/lr/lrcget/package.nix
+++ b/pkgs/by-name/lr/lrcget/package.nix
@@ -18,6 +18,7 @@
   openssl,
   sqlite,
   webkitgtk_4_1,
+  zstd,
 
   nix-update-script,
 }:
@@ -122,19 +123,22 @@ rustPlatform.buildRustPackage rec {
     nodejs
     npmHooks.npmConfigHook
     rustPlatform.bindgenHook
+    pkg-config
   ]
   ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
-    pkg-config
     wrapGAppsHook3
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     makeBinaryWrapper
   ];
 
-  buildInputs = lib.optionals (!stdenv.hostPlatform.isDarwin) [
+  buildInputs = [
+    sqlite
+    zstd
+  ]
+  ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
     alsa-lib
     openssl
-    sqlite
     webkitgtk_4_1
   ];
 
