From: "TarunYellapu" <86869295+TarunYellapu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lact: 0.9.0 -> 0.9.1
Date: Sat, 04 Jul 2026 15:23:09 +0000
Message-ID: <538408.patch.7851b89c4040@nixpkgs.nixlore.dev>
In-Reply-To: <538408@nixpkgs.nixlore.dev>
References: <538408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538408/commits/7851b89c404087651fe36ad157723df04c1c81fb
X-GitHub-Login: TarunYellapu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/lact/package.nix | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/la/lact/package.nix b/pkgs/by-name/la/lact/package.nix
index 83831a62c835..5cba545612c6 100644
--- a/pkgs/by-name/la/lact/package.nix
+++ b/pkgs/by-name/la/lact/package.nix
@@ -10,6 +10,7 @@
   gdk-pixbuf,
   gtk4,
   libadwaita,
+  libdisplay-info,
   libdrm,
   ocl-icd,
   vulkan-loader,
@@ -25,16 +26,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "lact";
-  version = "0.9.0";
+  version = "0.9.1";
 
   src = fetchFromGitHub {
     owner = "ilya-zlobintsev";
     repo = "LACT";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-c5GJf8AYgaAN3O6AVSEbJybEYb6lSHf7R24/1PKYhyM=";
+    hash = "sha256-/b5Cfexi/RtE3DkON5J3dc4aEX6aLZvIcAhsg6Kdv7M=";
   };
 
-  cargoHash = "sha256-Y+XdCmaDXdP7x22bYm//Ov7+IzlCr8GpFOgCXGFCfbA=";
+  cargoHash = "sha256-XV37VRbCaxySMgEqXmIA0TUpI9uR+6jGOzdMlEfWxDw=";
 
   nativeBuildInputs = [
     pkg-config
@@ -47,6 +48,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     gdk-pixbuf
     gtk4
     libadwaita
+    libdisplay-info
     libdrm
     ocl-icd
     vulkan-loader
@@ -55,6 +57,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
     fuse3
   ];
 
+  checkFlags = [
+    # Requires /dev/fuse, which is unavailable in the Nix build sandbox.
+    "--skip=tests::apply_settings"
+  ];
+
   # we do this here so that the binary is usable during integration tests
   env.RUSTFLAGS = lib.optionalString stdenv.targetPlatform.isElf (
     lib.concatStringsSep " " [
