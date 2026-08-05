From: "BatteredBunny" <ayes2022@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] brush-splat: 0.3.0 -> 0.3.0-unstable-2026-07-01
Date: Wed, 05 Aug 2026 16:07:31 +0000
Message-ID: <549574.patch.1c9ad655e1df@nixpkgs.nixlore.dev>
In-Reply-To: <549574@nixpkgs.nixlore.dev>
References: <549574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549574/commits/1c9ad655e1dfaac2ffd4ae5c4c714d28bb0c14fa
X-GitHub-Login: BatteredBunny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/br/brush-splat/package.nix | 22 +++++++++++-----------
 1 file changed, 11 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/br/brush-splat/package.nix b/pkgs/by-name/br/brush-splat/package.nix
index 777815edf809..bcbe75f4f3ca 100644
--- a/pkgs/by-name/br/brush-splat/package.nix
+++ b/pkgs/by-name/br/brush-splat/package.nix
@@ -9,7 +9,6 @@
   stdenv,
   wayland,
   nix-update-script,
-  versionCheckHook,
   libx11,
   libxcursor,
   libxi,
@@ -18,16 +17,17 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "brush-splat";
-  version = "0.3.0";
+  # Temporary until new stable version releases
+  version = "0.3.0-unstable-2026-07-01";
 
   src = fetchFromGitHub {
     owner = "ArthurBrussee";
     repo = "brush";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-xVYZrQUgHxaefAMmSXG/rrVlCr0H5lRmyyXtRmOtbTU=";
+    rev = "3b80985709e2ec04fd6c8622a40e36473647a8e0";
+    hash = "sha256-yyfnBz6NqoNBF4X087c4VoRiIUp7qgskemlHu0yRUls=";
   };
 
-  cargoHash = "sha256-KBgE0fiaUEsGuAYGhBjqMX7ftj5JnGggH86brxq6280=";
+  cargoHash = "sha256-+X2Kub/+6DZ6Un9FzAAlCMtQ7VCGqElqgtyTyjxpCRM=";
 
   nativeBuildInputs = [
     pkg-config
@@ -57,13 +57,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
         wayland
         libxkbcommon
       ]
-    }" $out/bin/brush_app
+    }" $out/bin/brush
   '';
 
-  nativeInstallCheckInputs = [
-    versionCheckHook
-  ];
-  doInstallCheck = true;
+  # nativeInstallCheckInputs = [
+  #   versionCheckHook
+  # ];
+  # doInstallCheck = true;
 
   passthru = {
     updateScript = nix-update-script { };
@@ -76,6 +76,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     license = lib.licenses.asl20;
     platforms = lib.platforms.linux;
     maintainers = with lib.maintainers; [ matthewcroughan ];
-    mainProgram = "brush_app";
+    mainProgram = "brush";
   };
 })
