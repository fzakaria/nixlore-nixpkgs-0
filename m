From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xrizer: 0.5 -> 0.6
Date: Sat, 17 Oct 2026 21:31:06 +0000
Message-ID: <575405.patch.ac22893abcba@nixpkgs.nixlore.dev>
In-Reply-To: <575405@nixpkgs.nixlore.dev>
References: <575405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575405/commits/ac22893abcbad101b2bae79b5d563253ec4d63ec
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/Supreeeme/xrizer/releases/tag/v0.6

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
(cherry picked from commit a61a96905ed95f0e09e7898894bdae1cb20b2243)
---
 pkgs/by-name/xr/xrizer/package.nix | 16 ++++++++++------
 1 file changed, 10 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/xr/xrizer/package.nix b/pkgs/by-name/xr/xrizer/package.nix
index 7ddf369be4b9..f047acba84ac 100644
--- a/pkgs/by-name/xr/xrizer/package.nix
+++ b/pkgs/by-name/xr/xrizer/package.nix
@@ -1,6 +1,5 @@
 {
   fetchFromGitHub,
-  fetchpatch2,
   lib,
   libGL,
   libxkbcommon,
@@ -21,16 +20,16 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "xrizer";
-  version = "0.5";
+  version = "0.6";
 
   src = fetchFromGitHub {
     owner = "Supreeeme";
     repo = "xrizer";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-y/K+eXECUi9wGol0IUuIUI9hqhEN8GHaOO5i1xMFNQo=";
+    hash = "sha256-o8iZfY2WbaWS6c+RHvhbTePzZZAn0N1Iq39scp4AtRQ=";
   };
 
-  cargoHash = "sha256-btGPIujawY5NPmx7hGBxW5ZYi2RvboyQpfw6fA3c3jE=";
+  cargoHash = "sha256-HVeKLohd73oBoiQHZE5jGwDJeLvR4J8I5zRnYvZlHoA=";
 
   nativeBuildInputs = [
     pkg-config
@@ -44,9 +43,14 @@ rustPlatform.buildRustPackage (finalAttrs: {
     openxr-loader
   ];
 
+  buildNoDefaultFeatures = true;
+  buildFeatures = [
+    "monado"
+  ];
+
+  env.XRIZER_VERSION = finalAttrs.version;
+
   postPatch = ''
-    substituteInPlace Cargo.toml \
-      --replace-fail 'features = ["static"]' 'features = ["linked"]'
     substituteInPlace src/graphics_backends/gl.rs \
       --replace-fail 'libGLX.so.0' '${lib.getLib libGL}/lib/libGLX.so.0'
   '';
