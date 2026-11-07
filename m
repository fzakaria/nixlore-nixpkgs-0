From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.async-tiff: fix build with system libs
Date: Sat, 07 Nov 2026 04:36:21 +0000
Message-ID: <584270.patch.7a0955c86772@nixpkgs.nixlore.dev>
In-Reply-To: <584270@nixpkgs.nixlore.dev>
References: <584270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584270/commits/7a0955c8677285b3cbd12824bd83543fedcec076
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/development/python-modules/async-tiff/default.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/async-tiff/default.nix b/pkgs/development/python-modules/async-tiff/default.nix
index 78d1499b503d..8cc88662278a 100644
--- a/pkgs/development/python-modules/async-tiff/default.nix
+++ b/pkgs/development/python-modules/async-tiff/default.nix
@@ -9,6 +9,8 @@
   llvmPackages,
   maturin,
   obspec,
+  pkg-config,
+  pkgsHostTarget,
 
   # tests dependencies
   pytestCheckHook,
@@ -36,7 +38,10 @@ buildPythonPackage (finalAttrs: {
 
   buildSystem = [ maturin ];
 
-  buildInputs = [ llvmPackages.libclang ];
+  buildInputs = [
+    llvmPackages.libclang
+    pkgsHostTarget.zstd
+  ];
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     pname = finalAttrs.pname;
@@ -53,6 +58,7 @@ buildPythonPackage (finalAttrs: {
     cargoSetupHook
     maturinBuildHook
     rustPlatform.bindgenHook
+    pkg-config
   ];
 
   dependencies = [
