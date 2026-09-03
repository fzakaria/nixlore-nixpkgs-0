From: "Ruud van Asseldonk" <dev@ruuda.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] butane: 0.29.0 -> 2.27.0
Date: Thu, 03 Sep 2026 12:08:48 +0000
Message-ID: <559513.patch.c2dc83c91856@nixpkgs.nixlore.dev>
In-Reply-To: <559513@nixpkgs.nixlore.dev>
References: <559513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559513/commits/c2dc83c9185677a94eeef7a610f4979ae0c195c4
X-GitHub-Login: ruuda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream, Butane has been merged into the Ignition repository. This
means that they now share a version number, every Ignition release is
also a Butane release. This means a one-time big jump in version number.
---
 pkgs/by-name/bu/butane/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/bu/butane/package.nix b/pkgs/by-name/bu/butane/package.nix
index 7897a9b2d95d..4a8fbd4085b4 100644
--- a/pkgs/by-name/bu/butane/package.nix
+++ b/pkgs/by-name/bu/butane/package.nix
@@ -6,23 +6,23 @@
 
 buildGoModule (finalAttrs: {
   pname = "butane";
-  version = "0.29.0";
+  version = "2.27.0";
 
   src = fetchFromGitHub {
     owner = "coreos";
-    repo = "butane";
+    repo = "ignition";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-lijMfxhUBopwbfEP4fEgszXh7zaRz7Xy1Y8PmatXXTE=";
+    hash = "sha256-CjYiBcUdbfrQWpMzvKjFG53SPVkQyxbQ/8coQt7BuH8=";
   };
 
   vendorHash = null;
 
   doCheck = false;
 
-  subPackages = [ "internal" ];
+  subPackages = [ "butane/internal" ];
 
   ldflags = [
-    "-X github.com/coreos/butane/internal/version.Raw=v${finalAttrs.version}"
+    "-X github.com/coreos/ignition/v2/butane/internal/version.Raw=v${finalAttrs.version}"
   ];
 
   postInstall = ''
@@ -33,7 +33,7 @@ buildGoModule (finalAttrs: {
     description = "Translates human-readable Butane configs into machine-readable Ignition configs";
     mainProgram = "butane";
     license = lib.licenses.asl20;
-    homepage = "https://github.com/coreos/butane";
+    homepage = "https://github.com/coreos/ignition";
     maintainers = with lib.maintainers; [
       elijahcaine
       ruuda
