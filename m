From: "Heitor Augusto" <44377258+HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cosmic-launcher: enable hardware acceleration by default
Date: Tue, 22 Sep 2026 03:18:46 +0000
Message-ID: <565709.patch.d73f091fe545@nixpkgs.nixlore.dev>
In-Reply-To: <565709@nixpkgs.nixlore.dev>
References: <565709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565709/commits/d73f091fe5454c4c6ebdf1fcb613c0e5ffdb2a06
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From upstream: pop-os/cosmic-launcher#475
---
 pkgs/by-name/co/cosmic-launcher/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/co/cosmic-launcher/package.nix b/pkgs/by-name/co/cosmic-launcher/package.nix
index 5f765a3c20c6..a4cc5c229af4 100644
--- a/pkgs/by-name/co/cosmic-launcher/package.nix
+++ b/pkgs/by-name/co/cosmic-launcher/package.nix
@@ -7,7 +7,7 @@
   libcosmicAppHook,
   nix-update-script,
   nixosTests,
-  enableHardwareAcceleration ? false,
+  enableHardwareAcceleration ? true,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -46,6 +46,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "target/${stdenv.hostPlatform.rust.cargoShortTarget}"
   ];
 
+  buildNoDefaultFeatures = true;
   buildFeatures = lib.optional enableHardwareAcceleration "wgpu";
 
   passthru = {
