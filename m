From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] swgp-go: 1.8.0-0-unstable-2026-01-24 -> 1.9.0
Date: Sat, 14 Feb 2026 12:30:27 +0000
Message-ID: <490374.patch.8893eb0b5474@nixpkgs.nixlore.dev>
In-Reply-To: <490374@nixpkgs.nixlore.dev>
References: <490374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490374/commits/8893eb0b547419a2aa0667d0581741f53c06e290
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 - switch to buildGo126Module, as 1.26 is required
 - use finalAttrs
---
 pkgs/by-name/sw/swgp-go/package.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/sw/swgp-go/package.nix b/pkgs/by-name/sw/swgp-go/package.nix
index 99096eb601e9..b97c233a0015 100644
--- a/pkgs/by-name/sw/swgp-go/package.nix
+++ b/pkgs/by-name/sw/swgp-go/package.nix
@@ -1,23 +1,23 @@
 {
-  buildGoModule,
+  buildGo126Module,
   lib,
   fetchFromGitHub,
   # doubles the binary size
   withPprof ? false,
 }:
 
-buildGoModule {
+buildGo126Module (finalAttrs: {
   pname = "swgp-go";
-  version = "1.8.0-0-unstable-2026-01-24";
+  version = "1.9.0";
 
   src = fetchFromGitHub {
     owner = "database64128";
     repo = "swgp-go";
-    rev = "12be9c3ac0ea2c39b167cde708192935f7263a76";
-    hash = "sha256-0W7yioZc86xfjrJKeCAPT4mLWyrQDaBa9QbGjrR/Tpc=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-GnWcpAXViyO0T9u/AwVPr0SxvohuX+60C8j2kZbyKD0=";
   };
 
-  vendorHash = "sha256-Ghv5FwSPQSUFQ1t2zWTXpFggCA4/qrQmnVYkYBF8AQ4=";
+  vendorHash = "sha256-qiFFXL2nFZhsUsAZ98FRS2kF4ROaQUat5Skceh1DWaQ=";
 
   ldflags = [
     "-s"
@@ -41,4 +41,4 @@ buildGoModule {
     ];
     mainProgram = "swgp-go";
   };
-}
+})
