From: "Quinn Edenfield" <quinn@qeden.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libkrun-efi: 1.15.1 -> 1.16.0
Date: Sun, 14 Dec 2025 23:02:04 +0000
Message-ID: <470866.patch.e706acff2e28@nixpkgs.nixlore.dev>
In-Reply-To: <470866@nixpkgs.nixlore.dev>
References: <470866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470866/commits/e706acff2e28c6e81949cf5e8a3b5f2dce34e47b
X-GitHub-Login: quinneden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libkrun-efi/package.nix | 48 +++++++++++++++++++------
 1 file changed, 37 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/li/libkrun-efi/package.nix b/pkgs/by-name/li/libkrun-efi/package.nix
index e140e811a2ee..5d5ccfe8b55a 100644
--- a/pkgs/by-name/li/libkrun-efi/package.nix
+++ b/pkgs/by-name/li/libkrun-efi/package.nix
@@ -8,18 +8,27 @@
   libkrun-efi,
   moltenvk,
   pkg-config,
+  buildPackages,
   rustc,
   rustPlatform,
   rutabaga_gfx,
   nix-update-script,
   stdenv,
-  buildPackages,
   meson,
   ninja,
   vulkan-headers,
   withGpu ? true,
 }:
 let
+  version = "1.16.0";
+
+  src = fetchFromGitHub {
+    owner = "containers";
+    repo = "libkrun";
+    tag = "v${version}";
+    hash = "sha256-ZMR6+psxA8IOidilcZxoiwiL4Npo6kBmGDt/96oTjdE=";
+  };
+
   virglrenderer = stdenv.mkDerivation (finalAttrs: {
     pname = "virglrenderer";
     version = "0.10.4d-krunkit";
@@ -59,17 +68,30 @@ let
       maintainers = [ lib.maintainers.quinneden ];
     };
   });
+
+  initBinary = buildPackages.pkgsCross.aarch64-multiplatform.pkgsStatic.stdenv.mkDerivation {
+    pname = "libkrun-init";
+    inherit version src;
+
+    dontConfigure = true;
+
+    buildPhase = ''
+      runHook preBuild
+      cd init
+      $CC -O2 -static -Wall -o init init.c
+      runHook postBuild
+    '';
+
+    installPhase = ''
+      runHook preInstall
+      install -D init $out/init
+      runHook postInstall
+    '';
+  };
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "libkrun-efi";
-  version = "1.15.1";
-
-  src = fetchFromGitHub {
-    owner = "containers";
-    repo = "libkrun";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-VhlFyYJ/TH12I3dUq0JTus60rQEJq5H4Pm1puCnJV5A=";
-  };
+  inherit version src;
 
   outputs = [
     "out"
@@ -77,8 +99,8 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   cargoDeps = rustPlatform.fetchCargoVendor {
-    inherit (finalAttrs) src;
-    hash = "sha256-dK3V7HCCvTqmQhB5Op2zmBPa9FO3h9gednU9tpQk+1U=";
+    inherit src;
+    hash = "sha256-WZDLz560Un+2P+I6y9V3RB4jiHW0NLN0X8y2TAvwFp8=";
   };
 
   nativeBuildInputs = [
@@ -102,6 +124,10 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optional withGpu "GPU=1";
 
+  preBuild = ''
+    cp ${initBinary}/init init/init
+  '';
+
   passthru = {
     tests.withoutGpu = libkrun-efi.override { withGpu = false; };
     updateScript = nix-update-script { };
