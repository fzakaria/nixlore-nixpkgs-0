From: "magicquark" <198001825+magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] dnscrypt-proxy: 2.1.18 -> 2.1.20
Date: Wed, 21 Oct 2026 04:35:42 +0000
Message-ID: <576681.patch.1fe10b89ed0a@nixpkgs.nixlore.dev>
In-Reply-To: <576681@nixpkgs.nixlore.dev>
References: <576681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576681/commits/1fe10b89ed0a22856a0dc652d7528bd377f345dc
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release:
https://github.com/DNSCrypt/dnscrypt-proxy/releases/tag/2.1.19
https://github.com/DNSCrypt/dnscrypt-proxy/releases/tag/2.1.20

Now requires Go 1.27 (https://github.com/DNSCrypt/dnscrypt-proxy/commit/077711077639e4e905e7b18292e4d57a0d5e9df7), which is not the default Go version at present, so use `buildGo127Module`.
---
 pkgs/by-name/dn/dnscrypt-proxy/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/dn/dnscrypt-proxy/package.nix b/pkgs/by-name/dn/dnscrypt-proxy/package.nix
index d52c5b80e1ff..c619d4c82c32 100644
--- a/pkgs/by-name/dn/dnscrypt-proxy/package.nix
+++ b/pkgs/by-name/dn/dnscrypt-proxy/package.nix
@@ -1,14 +1,14 @@
 {
   lib,
-  buildGoModule,
+  buildGo127Module,
   fetchFromGitHub,
   fetchpatch,
   nixosTests,
 }:
 
-buildGoModule (finalAttrs: {
+buildGo127Module (finalAttrs: {
   pname = "dnscrypt-proxy";
-  version = "2.1.18";
+  version = "2.1.20";
 
   vendorHash = null;
 
@@ -18,7 +18,7 @@ buildGoModule (finalAttrs: {
     owner = "DNSCrypt";
     repo = "dnscrypt-proxy";
     rev = finalAttrs.version;
-    hash = "sha256-Ol1S2dNVLvXjRbKFf+rlTHtbvybu8fO6DcMoJIgUArY=";
+    hash = "sha256-mNOtMC5GXIE/SSPNyuEBbXQvYj4vvVAc83cQ2jeT978=";
   };
 
   patches = [
