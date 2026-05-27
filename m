From: "Cobalt" <cobalt@cobalt.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] harfbuzz: 13.2.1 -> 14.4.0
Date: Wed, 27 May 2026 00:04:36 +0000
Message-ID: <524641.patch.c34c1b4b0a7c@nixpkgs.nixlore.dev>
In-Reply-To: <524641@nixpkgs.nixlore.dev>
References: <524641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524641/commits/c34c1b4b0a7c205f117870ee40937c6dccad3732
X-GitHub-Login: Chaostheorie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ha/harfbuzz/package.nix | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ha/harfbuzz/package.nix b/pkgs/by-name/ha/harfbuzz/package.nix
index 881b996970e3..c6d539f7517b 100644
--- a/pkgs/by-name/ha/harfbuzz/package.nix
+++ b/pkgs/by-name/ha/harfbuzz/package.nix
@@ -14,6 +14,8 @@
     lib.meta.availableOn stdenv.hostPlatform gobject-introspection
     && stdenv.hostPlatform.emulatorAvailable buildPackages,
   withRaster ? false,
+  withVector ? false,
+  withGPU ? false,
   withCairo ? false,
   cairo,
   icu,
@@ -37,11 +39,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "harfbuzz${lib.optionalString withIcu "-icu"}";
-  version = "13.2.1";
+  version = "14.4.0";
 
   src = fetchurl {
     url = "https://github.com/harfbuzz/harfbuzz/releases/download/${finalAttrs.version}/harfbuzz-${finalAttrs.version}.tar.xz";
-    hash = "sha256-ZpXaPrfhvgqjCS/k2BQzoztH9FGSWcdZ1ynjqaVcFCk=";
+    hash = "sha256-I1ftlmxs7Xv6cgsGQMAjEGWvARWPvqIVCT/6Fa7UQ3E=";
   };
 
   # This test fails reliably when executed through mesonCheckPhase but passes with
@@ -71,7 +73,13 @@ stdenv.mkDerivation (finalAttrs: {
     # Cairo causes transitive (build) dependencies on various X11 or other
     # GUI-related libraries, so it shouldn't be re-added lightly.
     (lib.mesonEnable "cairo" withCairo)
+    # experimental libraries
     (lib.mesonEnable "raster" withRaster)
+    (lib.mesonEnable "vector" withVector)
+    (lib.mesonEnable "gpu" withGPU)
+    # hb-gpu has a dependency on glfw3, which would introduce a cyclic dependency on harfbuzz
+    # (glfw3 -> libdecor -> gtk3 -> harfbuzz)
+    (lib.mesonEnable "gpu_demo" false)
     # chafa is only used in a development utility, not in the library
     (lib.mesonEnable "chafa" false)
     (lib.mesonEnable "coretext" withCoreText)
