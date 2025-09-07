From: "Volker Diels-Grabsch" <v@njh.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] wireguard-go: remove injections of custom shortVer
Date: Sun, 07 Sep 2025 14:46:22 +0000
Message-ID: <440959.patch.e5af3da4df7b@nixpkgs.nixlore.dev>
In-Reply-To: <440959@nixpkgs.nixlore.dev>
References: <440959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440959/commits/e5af3da4df7b29b75633766596ef6369ed0fdfa7
X-GitHub-Login: vog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Due to the previous changes, shortVer is no longer custom at all.
It is just equal to the official version number, so the custom
injections became essentially no-ops.
---
 pkgs/by-name/wi/wireguard-go/package.nix | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/pkgs/by-name/wi/wireguard-go/package.nix b/pkgs/by-name/wi/wireguard-go/package.nix
index cd8c2d331e3f..6386c2966000 100644
--- a/pkgs/by-name/wi/wireguard-go/package.nix
+++ b/pkgs/by-name/wi/wireguard-go/package.nix
@@ -10,7 +10,6 @@ buildGoModule (
   finalAttrs:
   let
     version = "0.0.20250522";
-    shortVer = version;
   in
   {
     pname = "wireguard-go";
@@ -24,9 +23,6 @@ buildGoModule (
     postPatch = ''
       # Skip formatting tests
       rm -f format_test.go
-
-      # Inject version
-      printf 'package main\n\nconst Version = "${shortVer}"' > version.go
     '';
 
     vendorHash = "sha256-sCajxTV26jjlmgmbV4GG6hg9NkLGS773ZbFyKucvuBE=";
@@ -56,7 +52,7 @@ buildGoModule (
 
     passthru.tests.version = testers.testVersion {
       package = wireguard-go;
-      version = "v${shortVer}";
+      version = "v${version}";
     };
 
     meta = with lib; {
