From: "Baptiste Girardeau" <contact@bgirardeau.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] agent-browser: 0.41.1 -> 0.43.0
Date: Sat, 14 Nov 2026 14:09:47 +0000
Message-ID: <588188.patch.62b17679b490@nixpkgs.nixlore.dev>
In-Reply-To: <588188@nixpkgs.nixlore.dev>
References: <588188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588188/commits/62b17679b4904162fa72bef8b140be9a738c70c9
X-GitHub-Login: baptiste0928
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ag/agent-browser/package.nix | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ag/agent-browser/package.nix b/pkgs/by-name/ag/agent-browser/package.nix
index 3e5b5a871df0..f4f96cf5f31b 100644
--- a/pkgs/by-name/ag/agent-browser/package.nix
+++ b/pkgs/by-name/ag/agent-browser/package.nix
@@ -19,18 +19,18 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "agent-browser";
-  version = "0.41.1";
+  version = "0.43.0";
 
   src = fetchFromGitHub {
     owner = "vercel-labs";
     repo = "agent-browser";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-/YPVYdRNhOkW09WF63xhSwELNzv/D1cOvQep5taIlVQ=";
+    hash = "sha256-+hmbSIgTqs5uZW7j0hAhz/9Fd24Np80DfoccqN4fGF4=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/cli";
 
-  cargoHash = "sha256-LSBCYZtGjWmQRE7AXRpxEwyDZySEkRsPdTZbH8JIdzc=";
+  cargoHash = "sha256-MKTL/1k3gvGB0ylg4iAi2WyZ1sNrEpBJVtvjc7J6maA=";
 
   # Place the pre-built dashboard where RustEmbed expects it
   postUnpack = ''
@@ -60,8 +60,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
   # Some tests use a shared state that makes them flaky when run concurrently.
   dontUseCargoParallelTests = true;
 
+  checkFlags = [
+    # Launches Chrome.
+    "--skip=a_rejected_write_with_stripped_credentials_still_reaches_the_replay"
+  ]
   # https://github.com/vercel-labs/agent-browser/blob/v0.39.1/cli/src/install.rs#L401-L411
-  checkFlags = lib.optionals (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64) [
+  ++ lib.optionals (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64) [
     "--skip=install_rejects_an_invalid_explicit_ca_before_network_or_daemon"
   ];
 
@@ -95,7 +99,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
         inherit pnpm;
         pnpmWorkspaces = [ "dashboard" ];
         fetcherVersion = 4;
-        hash = "sha256-9PXr76pm/3QR25tSxP0uqV462UGraSbhCRigpg2kbww=";
+        hash = "sha256-gSxTBHR2Fcaq/hUSiOMK5W+6+fLw/D2sCRurXEP8ApI=";
       };
 
       pnpmWorkspaces = [ "dashboard" ];
