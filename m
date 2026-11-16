From: "abc12345d" <44512722+abc12345d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] insulator2: fix build with system sqlite and wrap GTK/WebKit dependencies
Date: Mon, 16 Nov 2026 00:00:16 +0000
Message-ID: <588809.patch.6ede81638dcd@nixpkgs.nixlore.dev>
In-Reply-To: <588809@nixpkgs.nixlore.dev>
References: <588809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588809/commits/6ede81638dcdbba1037318b1922b4dfe1af5b5bc
X-GitHub-Login: abc12345d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

assisted-by: Gemini 4 Argon
---
 pkgs/by-name/in/insulator2/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/in/insulator2/package.nix b/pkgs/by-name/in/insulator2/package.nix
index 93275d2bb39a..26eff71299f1 100644
--- a/pkgs/by-name/in/insulator2/package.nix
+++ b/pkgs/by-name/in/insulator2/package.nix
@@ -20,6 +20,8 @@
   libsoup_3,
   openssl,
   curl,
+  sqlite,
+  wrapGAppsHook3,
 
   nix-update-script,
 }:
@@ -80,6 +82,7 @@ stdenv.mkDerivation (finalAttrs: {
     rustPlatform.cargoSetupHook
     yarn-berry_4
     yarn-berry_4.yarnBerryConfigHook
+    wrapGAppsHook3
   ];
 
   buildInputs = [
@@ -89,6 +92,7 @@ stdenv.mkDerivation (finalAttrs: {
     openssl
     webkitgtk_4_1
     curl
+    sqlite
   ];
 
   env.OPENSSL_NO_VENDOR = 1;
