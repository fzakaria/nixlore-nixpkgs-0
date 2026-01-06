From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] rumdl: 0.0.210 -> 0.0.211
Date: Tue, 06 Jan 2026 05:30:08 +0000
Message-ID: <477357.patch.9457d0593e6f@nixpkgs.nixlore.dev>
In-Reply-To: <477357@nixpkgs.nixlore.dev>
References: <477357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477357/commits/9457d0593e6f216e4867804e2278728d8d6f21f3
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/rvben/rumdl/compare/v0.0.210...v0.0.211

Remove the target/debug workaround:
https://github.com/rvben/rumdl/commit/7c94db063f137fc7270a849d0bc01fd447b8eaef
---
 pkgs/by-name/ru/rumdl/package.nix | 11 +++--------
 1 file changed, 3 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/ru/rumdl/package.nix b/pkgs/by-name/ru/rumdl/package.nix
index 285abb53d5e2..0ac9b88e334e 100644
--- a/pkgs/by-name/ru/rumdl/package.nix
+++ b/pkgs/by-name/ru/rumdl/package.nix
@@ -10,26 +10,21 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "rumdl";
-  version = "0.0.210";
+  version = "0.0.211";
 
   src = fetchFromGitHub {
     owner = "rvben";
     repo = "rumdl";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-AxJzCRZCfm8DbybWgYnAb8kQEYXA0FCfvI8OxQwrcgI=";
+    hash = "sha256-EW/JQlzve46eKCuDqXmvdeU1X3khtuk/WiUD5XoD+N4=";
   };
 
-  cargoHash = "sha256-4PNacVB31uVtyNfQbYpgUmu8RxXbbXvaWS0bzYEAaOI=";
+  cargoHash = "sha256-dres1qO4YqmGwnjFDp6alh5+QTQa4liDBv6iMXFBlck=";
 
   cargoBuildFlags = [
     "--bin=rumdl"
   ];
 
-  postPatch = ''
-    substituteInPlace tests/cli_alias_test.rs --replace-fail \
-      'target/debug' "target/${stdenvNoCC.hostPlatform.rust.rustcTargetSpec}/$cargoCheckType"
-  '';
-
   # Non-specific tests often fail on Darwin (especially aarch64-darwin),
   # on both Hydra and GitHub-hosted runners, even with __darwinAllowLocalNetworking enabled.
   doCheck = !stdenvNoCC.hostPlatform.isDarwin;
