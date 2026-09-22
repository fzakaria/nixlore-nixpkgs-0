From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] {cosmic-launcher,xdg-desktop-portal-cosmic}: add support for configuring HW accel
Date: Tue, 22 Sep 2026 03:18:45 +0000
Message-ID: <565709.patch.7ea79ee5e5c6@nixpkgs.nixlore.dev>
In-Reply-To: <565709@nixpkgs.nixlore.dev>
References: <565709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565709/commits/7ea79ee5e5c6a230f305ad392f82470b3c1ffa2f
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/cosmic-launcher/package.nix           | 3 +++
 pkgs/by-name/xd/xdg-desktop-portal-cosmic/package.nix | 3 +++
 2 files changed, 6 insertions(+)

diff --git a/pkgs/by-name/co/cosmic-launcher/package.nix b/pkgs/by-name/co/cosmic-launcher/package.nix
index 6e2e92d05ff9..5f765a3c20c6 100644
--- a/pkgs/by-name/co/cosmic-launcher/package.nix
+++ b/pkgs/by-name/co/cosmic-launcher/package.nix
@@ -7,6 +7,7 @@
   libcosmicAppHook,
   nix-update-script,
   nixosTests,
+  enableHardwareAcceleration ? false,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -45,6 +46,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "target/${stdenv.hostPlatform.rust.cargoShortTarget}"
   ];
 
+  buildFeatures = lib.optional enableHardwareAcceleration "wgpu";
+
   passthru = {
     tests = {
       inherit (nixosTests)
diff --git a/pkgs/by-name/xd/xdg-desktop-portal-cosmic/package.nix b/pkgs/by-name/xd/xdg-desktop-portal-cosmic/package.nix
index e76f6402cf15..f1e469d0255f 100644
--- a/pkgs/by-name/xd/xdg-desktop-portal-cosmic/package.nix
+++ b/pkgs/by-name/xd/xdg-desktop-portal-cosmic/package.nix
@@ -14,6 +14,7 @@
   cosmic-wallpapers,
   nix-update-script,
   nixosTests,
+  enableHardwareAcceleration ? false,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -67,6 +68,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "target/${stdenv.hostPlatform.rust.cargoShortTarget}"
   ];
 
+  buildFeatures = lib.optional enableHardwareAcceleration "wgpu";
+
   passthru = {
     tests = {
       inherit (nixosTests)
