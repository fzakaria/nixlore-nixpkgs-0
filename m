From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] moonfire-nvr: 0.7.20 -> 0.7.31
Date: Mon, 08 Jun 2026 23:44:35 +0000
Message-ID: <529701.patch.596c89a917db@nixpkgs.nixlore.dev>
In-Reply-To: <529701@nixpkgs.nixlore.dev>
References: <529701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529701/commits/596c89a917db556bc50b06fc088a36d3dd197343
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/scottlamb/moonfire-nvr/releases/tag/v0.7.21
https://github.com/scottlamb/moonfire-nvr/releases/tag/v0.7.22
https://github.com/scottlamb/moonfire-nvr/releases/tag/v0.7.23
https://github.com/scottlamb/moonfire-nvr/releases/tag/v0.7.24
https://github.com/scottlamb/moonfire-nvr/releases/tag/v0.7.25
https://github.com/scottlamb/moonfire-nvr/releases/tag/v0.7.26
https://github.com/scottlamb/moonfire-nvr/releases/tag/v0.7.27
https://github.com/scottlamb/moonfire-nvr/releases/tag/v0.7.28
https://github.com/scottlamb/moonfire-nvr/releases/tag/v0.7.29
https://github.com/scottlamb/moonfire-nvr/releases/tag/v0.7.30
https://github.com/scottlamb/moonfire-nvr/releases/tag/v0.7.31
---
 pkgs/by-name/mo/moonfire-nvr/package.nix | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/mo/moonfire-nvr/package.nix b/pkgs/by-name/mo/moonfire-nvr/package.nix
index 42a9e5e1db0e..2cbfc8bcb29e 100644
--- a/pkgs/by-name/mo/moonfire-nvr/package.nix
+++ b/pkgs/by-name/mo/moonfire-nvr/package.nix
@@ -9,19 +9,19 @@
   testers,
   moonfire-nvr,
   nodejs,
-  pnpm_9,
+  pnpm_10,
   fetchPnpmDeps,
   pnpmConfigHook,
 }:
 
 let
   pname = "moonfire-nvr";
-  version = "0.7.20";
+  version = "0.7.31";
   src = fetchFromGitHub {
     owner = "scottlamb";
     repo = "moonfire-nvr";
     tag = "v${version}";
-    hash = "sha256-0EaGqZUmYGxLHcJAhlbG2wZMDiVv8U1bcTQqMx0aTo0=";
+    hash = "sha256-QgsaiWcXeU4y7z9mcqUAl4mQ/M4p38yRjOB/4MKlpVA=";
   };
   ui = stdenv.mkDerivation (finalAttrs: {
     inherit version src;
@@ -30,14 +30,14 @@ let
     nativeBuildInputs = [
       nodejs
       pnpmConfigHook
-      pnpm_9
+      pnpm_10
     ];
     pnpmDeps = fetchPnpmDeps {
       inherit (finalAttrs) pname version src;
-      pnpm = pnpm_9;
+      pnpm = pnpm_10;
       sourceRoot = "${finalAttrs.src.name}/ui";
-      fetcherVersion = 3;
-      hash = "sha256-1bkuou8jfWqdev4ZlpqvC4BRrFj//LK6ImVvSeMUEuM=";
+      fetcherVersion = 4;
+      hash = "sha256-U/SHOVlx0kj1hfl09KcPg3CQZX9HZE5SghVEThWL1RA=";
     };
     installPhase = ''
       runHook preInstall
@@ -53,7 +53,7 @@ rustPlatform.buildRustPackage {
 
   sourceRoot = "${src.name}/server";
 
-  cargoHash = "sha256-+L4XofUFvhJDPGv4fAGYXFNpuNd01k/P63LH2tXXHE0=";
+  cargoHash = "sha256-TDFe5pD+8eSwvw0h9GLM+JfODlSBU1CO8fw4FVjy8xk=";
 
   env.VERSION = "v${version}";
 
