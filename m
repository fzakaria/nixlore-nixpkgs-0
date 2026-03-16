From: "Aaron Jheng" <wentworth@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] weaver: 0.21.2 -> 0.22.1
Date: Mon, 16 Mar 2026 05:17:29 +0000
Message-ID: <500303.patch.b26c6f93ca78@nixpkgs.nixlore.dev>
In-Reply-To: <500303@nixpkgs.nixlore.dev>
References: <500303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500303/commits/b26c6f93ca78abcf3eee2f3889cf32098f187466
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/we/weaver/package.nix | 35 +++++++++++++++---------------
 1 file changed, 18 insertions(+), 17 deletions(-)

diff --git a/pkgs/by-name/we/weaver/package.nix b/pkgs/by-name/we/weaver/package.nix
index 218d5028b150..16b99c54600f 100644
--- a/pkgs/by-name/we/weaver/package.nix
+++ b/pkgs/by-name/we/weaver/package.nix
@@ -3,41 +3,41 @@
   stdenv,
   rustPlatform,
   fetchFromGitHub,
-  fetchNpmDeps,
+  fetchPnpmDeps,
   testers,
   installShellFiles,
   pkg-config,
   openssl,
   nodejs,
-  npmHooks,
+  pnpm_10,
+  pnpmConfigHook,
   python3,
 }:
 
+let
+  pnpm = pnpm_10;
+in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "weaver";
-  version = "0.21.2";
+  version = "0.22.1";
 
   src = fetchFromGitHub {
     owner = "open-telemetry";
     repo = "weaver";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-LMDJg3IKrKRPDkprwlWmBVeaZeI2dZht0eHv7eVGqjo=";
+    hash = "sha256-PMvayBLXufAIOrLquoSxXqjxbymaFFAvY1EXI23DFeI=";
   };
 
-  cargoHash = "sha256-EzY7OtgPDxT3g2ISV0VZTKa9kLqtKJZH4zT9v2xN/s8=";
+  cargoHash = "sha256-9wUb7c91OEnEiWVQrJRN0tFotIo3ZCtodgELUakEKig=";
 
-  postPatch = ''
-    # Remove build.rs to build UI separately.
-    rm build.rs
-  '';
-
-  npmDeps = fetchNpmDeps {
-    name = "${finalAttrs.pname}-${finalAttrs.version}-npm-deps";
-    inherit (finalAttrs) src;
+  pnpmDeps = fetchPnpmDeps {
+    inherit (finalAttrs) pname version src;
     sourceRoot = "${finalAttrs.src.name}/ui";
-    hash = "sha256-VOL2BLTfJ1nM2L3IZpixOuAaBUHVJX032MGb3+eousY=";
+    inherit pnpm;
+    fetcherVersion = 3;
+    hash = "sha256-GSg97V12KiHVNQeFGbpYm46Bd40WKvnBjt6h1T/t6Tw=";
   };
-  npmRoot = "ui";
+  pnpmRoot = "ui";
 
   buildInputs = [ openssl ];
 
@@ -45,7 +45,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
     installShellFiles
     pkg-config
     nodejs
-    npmHooks.npmConfigHook
+    pnpmConfigHook
+    pnpm
     python3
   ];
 
@@ -56,7 +57,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   preBuild = ''
     pushd ui
-    npm run build
+    pnpm build
     popd
   '';
 
