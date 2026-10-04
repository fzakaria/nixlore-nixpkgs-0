From: "stefan" <stefan.r.boca@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] topcoat-cli: 0.9.0 -> 0.10.0
Date: Sun, 04 Oct 2026 05:59:17 +0000
Message-ID: <570072.patch.364fdee6fac9@nixpkgs.nixlore.dev>
In-Reply-To: <570072@nixpkgs.nixlore.dev>
References: <570072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570072/commits/364fdee6fac9efd4c2643e8d1f639885d0f270de
X-GitHub-Login: stefanboca
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/to/topcoat-cli/package.nix | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/to/topcoat-cli/package.nix b/pkgs/by-name/to/topcoat-cli/package.nix
index 4eb7c29969dc..55eca55e3053 100644
--- a/pkgs/by-name/to/topcoat-cli/package.nix
+++ b/pkgs/by-name/to/topcoat-cli/package.nix
@@ -2,10 +2,12 @@
   fetchFromGitHub,
   lib,
   rustPlatform,
+  rustfmt,
+  versionCheckHook,
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "topcoat-cli";
-  version = "0.9.0";
+  version = "0.10.0";
 
   __structuredAttrs = true;
 
@@ -13,10 +15,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "tokio-rs";
     repo = "topcoat";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-BsirKja5/ZIW4L6bDqIP6NfF8kmdaLrOAyJ705epevI=";
+    hash = "sha256-rbZlsfBHwVqzlzI0TRD7Uq8ril3guyFPCj6UNUnaz68=";
   };
 
-  cargoHash = "sha256-/7P8JclH3jl1kOGOh2PMUJH8C9JOkYM64THBhLNrsCY=";
+  cargoHash = "sha256-1DHepVBNTPAC/fcxMwUGNXJm4ue5cWsczt14gSHUITc=";
 
   cargoBuildFlags = [
     "-p"
@@ -27,6 +29,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "topcoat-cli"
   ];
 
+  nativeCheckInputs = [ rustfmt ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+  versionCheckProgramArg = "--version";
+
   meta = {
     description = "CLI for Topcoat, a modular, batteries-included Rust web framework for server-rendered apps";
     homepage = "https://github.com/tokio-rs/topcoat";
