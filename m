From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] juicefs: fix build with system libs
Date: Wed, 25 Nov 2026 05:03:21 +0000
Message-ID: <592823.patch.f6ce566af2c2@nixpkgs.nixlore.dev>
In-Reply-To: <592823@nixpkgs.nixlore.dev>
References: <592823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592823/commits/f6ce566af2c2dcd6322ac933286fc447952c671b
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/ju/juicefs/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/ju/juicefs/package.nix b/pkgs/by-name/ju/juicefs/package.nix
index c7e1f642725d..c6e14459e47c 100644
--- a/pkgs/by-name/ju/juicefs/package.nix
+++ b/pkgs/by-name/ju/juicefs/package.nix
@@ -2,6 +2,9 @@
   lib,
   buildGoModule,
   fetchFromGitHub,
+  pkg-config,
+  sqlite,
+  zstd,
 }:
 
 buildGoModule (finalAttrs: {
@@ -17,6 +20,13 @@ buildGoModule (finalAttrs: {
 
   vendorHash = "sha256-3CXp4W3SYnRTpZlksWy+oz4uTVoqJ9FG41jePQPfx/Y=";
 
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [
+    sqlite
+    zstd
+  ];
+
   excludedPackages = [ "sdk/java/libjfs" ];
 
   ldflags = [
