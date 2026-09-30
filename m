From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cdxgen: 13.0.1 -> 13.2.0
Date: Wed, 30 Sep 2026 06:24:46 +0000
Message-ID: <568503.patch.9b277b42a9f6@nixpkgs.nixlore.dev>
In-Reply-To: <568503@nixpkgs.nixlore.dev>
References: <568503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568503/commits/9b277b42a9f67296843fba23e284e24926ffee8f
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/cdxgen/cdxgen/releases/tag/v13.2.0
Diff: https://github.com/cdxgen/cdxgen/compare/v13.0.1...v13.2.0
---
 pkgs/by-name/cd/cdxgen/package.nix | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/cd/cdxgen/package.nix b/pkgs/by-name/cd/cdxgen/package.nix
index 68177256b6fe..b7d0621cdac8 100644
--- a/pkgs/by-name/cd/cdxgen/package.nix
+++ b/pkgs/by-name/cd/cdxgen/package.nix
@@ -4,7 +4,7 @@
   lib,
   makeWrapper,
   nodejs,
-  pnpm_11,
+  pnpm_12,
   fetchPnpmDeps,
   pnpmConfigHook,
   stdenv,
@@ -15,28 +15,28 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "cdxgen";
-  version = "13.0.1";
+  version = "13.2.0";
 
   src = fetchFromGitHub {
     owner = "cdxgen";
     repo = "cdxgen";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-wnvAeZprSUDCFO5UXyycrF2cZ+a/E70k5V8CM6IJ0NM=";
+    hash = "sha256-mOCLKCpxSBqIk3VN5IBIW3SxZWYT2mD8nF197D1VELc=";
   };
 
   nativeBuildInputs = [
     makeWrapper
     nodejs
     pnpmConfigHook
-    pnpm_11
+    pnpm_12
   ]
   ++ lib.optional stdenv.hostPlatform.isDarwin cctools.libtool;
 
   pnpmDeps = fetchPnpmDeps {
     inherit (finalAttrs) pname version src;
-    pnpm = pnpm_11;
+    pnpm = pnpm_12;
     fetcherVersion = 4;
-    hash = "sha256-hVa6Um0WkcsI8MwwkqwFwOqESTMzR2Ox9DSmESzEDfQ=";
+    hash = "sha256-xgxO0AgtAKyVIpqaEDtaYK0Tzx+JD+rZvTXLcLyg94I=";
   };
 
   installPhase = ''
@@ -83,6 +83,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Creates CycloneDX Software Bill-of-Materials (SBOM) for your projects from source and container images";
     mainProgram = "cdxgen";
     homepage = "https://github.com/cdxgen/cdxgen";
+    changelog = "https://github.com/cdxgen/cdxgen/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [
       quincepie
