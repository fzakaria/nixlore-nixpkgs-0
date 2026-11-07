From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rattler-build: enable structuredAttrs
Date: Sat, 07 Nov 2026 14:58:13 +0000
Message-ID: <584525.patch.dc4b75b659be@nixpkgs.nixlore.dev>
In-Reply-To: <584525@nixpkgs.nixlore.dev>
References: <584525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584525/commits/dc4b75b659bea85cd06cc82c10d44bb5884399bf
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/rattler-build/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ra/rattler-build/package.nix b/pkgs/by-name/ra/rattler-build/package.nix
index aa64bd13a465..fae3030271a6 100644
--- a/pkgs/by-name/ra/rattler-build/package.nix
+++ b/pkgs/by-name/ra/rattler-build/package.nix
@@ -18,6 +18,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   pname = "rattler-build";
   version = "0.77.0";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "prefix-dev";
     repo = "rattler-build";
@@ -40,7 +42,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     installShellFiles
   ];
 
-  cargoBuildFlags = [ "--bin rattler-build" ]; # other bin like `generate-cli-docs` shouldn't be distributed.
+  cargoBuildFlags = [ "--bin=rattler-build" ]; # other bin like `generate-cli-docs` shouldn't be distributed.
 
   postInstall = lib.optionalString (stdenv.hostPlatform.emulatorAvailable buildPackages) (
     let
