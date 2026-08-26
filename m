From: "Pratham Patel" <prathampatel@thefossguy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/28] cosmic-app-library: 1.6.0 -> 1.7.0
Date: Wed, 26 Aug 2026 06:57:57 +0000
Message-ID: <556651.patch.c27664ecd5ed@nixpkgs.nixlore.dev>
In-Reply-To: <556651@nixpkgs.nixlore.dev>
References: <556651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556651/commits/c27664ecd5ed6f1e6f7311aaaf8b57295db07e8a
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/co/cosmic-app-library/package.nix | 38 ++++++++++++++++---
 1 file changed, 32 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/co/cosmic-app-library/package.nix b/pkgs/by-name/co/cosmic-app-library/package.nix
index 0426313c4af3..318a539329d2 100644
--- a/pkgs/by-name/co/cosmic-app-library/package.nix
+++ b/pkgs/by-name/co/cosmic-app-library/package.nix
@@ -9,19 +9,36 @@
   nixosTests,
 }:
 
-rustPlatform.buildRustPackage (finalAttrs: {
-  pname = "cosmic-app-library";
-  version = "1.6.0";
+let
+  version = "1.7.0";
 
   # nixpkgs-update: no auto update
   src = fetchFromGitHub {
     owner = "pop-os";
     repo = "cosmic-app-library";
-    tag = "epoch-${finalAttrs.version}";
-    hash = "sha256-9Swwvo1yny2PWK9n6NqH8tC/lOYplhNJXiENrhl+++U=";
+    tag = "epoch-${version}";
+    hash = "sha256-g77/wMG0e8yMYLnwfOTupJlBOKKGYpsbRNxkjCsCfvY=";
+  };
+
+  xdgen-generate = rustPlatform.buildRustPackage {
+    pname = "xdgen-generate";
+    version = "0.1.0";
+
+    src = "${src}/scripts/xdgen";
+
+    cargoHash = "sha256-u3ia4MOL1cNj3K5ofJ5piwEDsDna2ImZh9uSVRPIQ/o=";
+
+    meta.mainProgram = "xdgen-generate";
   };
+in
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "cosmic-app-library";
+  inherit version;
+
+  inherit src;
 
-  cargoHash = "sha256-Lq1Gs1/dcIxfWM4jNIH2qGu94HCC+JKxFdUTb/MDHzg=";
+  cargoHash = "sha256-pr90LG3H8hKD1dJAeO4vfLQLlihB7gjwvhlDNHdRTec=";
 
   separateDebugInfo = true;
   __structuredAttrs = true;
@@ -43,7 +60,16 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "target/${stdenv.hostPlatform.rust.cargoShortTarget}"
   ];
 
+  preInstall = ''
+    env \
+        APP_ID=com.system76.CosmicAppLibrary \
+        APP_NAME=cosmic-app-library \
+        ${lib.getExe xdgen-generate}
+  '';
+
   passthru = {
+    # so that we can build the script derivation by referencing this derivation
+    inherit xdgen-generate;
     tests = {
       inherit (nixosTests)
         cosmic
