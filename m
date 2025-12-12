From: "xNefas" <199727225+xNefas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] quantframe: 1.5.9 -> 1.5.10
Date: Fri, 12 Dec 2025 19:01:58 +0000
Message-ID: <470219.patch.89348e6c1290@nixpkgs.nixlore.dev>
In-Reply-To: <470219@nixpkgs.nixlore.dev>
References: <470219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470219/commits/89348e6c129082ad8b40dbea9dfe1405fc1877b6
X-GitHub-Login: xNefas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qu/quantframe/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/qu/quantframe/package.nix b/pkgs/by-name/qu/quantframe/package.nix
index dd896003c073..06e8fbd7db70 100644
--- a/pkgs/by-name/qu/quantframe/package.nix
+++ b/pkgs/by-name/qu/quantframe/package.nix
@@ -17,13 +17,13 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "quantframe";
-  version = "1.5.9";
+  version = "1.5.10";
 
   src = fetchFromGitHub {
     owner = "Kenya-DK";
     repo = "quantframe-react";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-jrGDgK/Z9oLSvtFfC+uIs0vj4Nku4Sp/bdR1MX/SK2E=";
+    hash = "sha256-4d1BFH0sF+qZoGhXL01huPYNg+/O8wrPxnIIJoTNauU=";
   };
 
   postPatch = ''
@@ -34,7 +34,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
       --replace-fail '"createUpdaterArtifacts": "v1Compatible"' '"createUpdaterArtifacts": false'
   '';
 
-  patches = [ ./0001-disable-telemetry.patch ];
+  patches = [./0001-disable-telemetry.patch];
 
   pnpmDeps = pnpm_9.fetchDeps {
     inherit (finalAttrs) pname version src;
@@ -64,7 +64,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   cargoRoot = "src-tauri";
   buildAndTestSubdir = finalAttrs.cargoRoot;
 
-  passthru.updateScript = nix-update-script { };
+  passthru.updateScript = nix-update-script {};
 
   meta = {
     description = "Warframe Market listings and transactions manager";
