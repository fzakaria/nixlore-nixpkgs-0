From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] rumdl: 0.0.203 -> 0.0.210
Date: Sun, 11 Jan 2026 04:18:26 +0000
Message-ID: <478919.patch.42a3390df08a@nixpkgs.nixlore.dev>
In-Reply-To: <478919@nixpkgs.nixlore.dev>
References: <478919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478919/commits/42a3390df08aa64fd9992d474e4059bae0e2ecd0
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/rvben/rumdl/compare/v0.0.203...v0.0.210

This patch aligns test code and the git dependency.

(cherry picked from commit b8f80f58b88d5231325727f1a04f8d7e06516f0f)
---
 pkgs/by-name/ru/rumdl/package.nix | 16 +++++++++++++---
 1 file changed, 13 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ru/rumdl/package.nix b/pkgs/by-name/ru/rumdl/package.nix
index a28dcaca7afc..4b97f8141851 100644
--- a/pkgs/by-name/ru/rumdl/package.nix
+++ b/pkgs/by-name/ru/rumdl/package.nix
@@ -3,31 +3,41 @@
   fetchFromGitHub,
   rustPlatform,
   stdenvNoCC,
+  gitMinimal,
   versionCheckHook,
   nix-update-script,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "rumdl";
-  version = "0.0.203";
+  version = "0.0.210";
 
   src = fetchFromGitHub {
     owner = "rvben";
     repo = "rumdl";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-co+DlgUUxHR77wXCapzCSScImL3NPzFXM5d1YFPZxgk=";
+    hash = "sha256-AxJzCRZCfm8DbybWgYnAb8kQEYXA0FCfvI8OxQwrcgI=";
   };
 
-  cargoHash = "sha256-gZw1DsKsIh4xeovJYj3lgQ+2cqqy8GfkEhtDfgq7LWs=";
+  cargoHash = "sha256-4PNacVB31uVtyNfQbYpgUmu8RxXbbXvaWS0bzYEAaOI=";
 
   cargoBuildFlags = [
     "--bin=rumdl"
   ];
 
+  postPatch = ''
+    substituteInPlace tests/cli_alias_test.rs --replace-fail \
+      'target/debug' "target/${stdenvNoCC.hostPlatform.rust.rustcTargetSpec}/$cargoCheckType"
+  '';
+
   # Non-specific tests often fail on Darwin (especially aarch64-darwin),
   # on both Hydra and GitHub-hosted runners, even with __darwinAllowLocalNetworking enabled.
   doCheck = !stdenvNoCC.hostPlatform.isDarwin;
 
+  nativeCheckInputs = [
+    gitMinimal
+  ];
+
   useNextest = true;
 
   cargoTestFlags = [
