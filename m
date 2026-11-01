From: "Romain Gautier" <mail@romain.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] frankenphp: 1.13.2 -> 1.13.4
Date: Sun, 01 Nov 2026 16:03:56 +0000
Message-ID: <581816.patch.697658ef3371@nixpkgs.nixlore.dev>
In-Reply-To: <581816@nixpkgs.nixlore.dev>
References: <581816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581816/commits/697658ef33712bbf19c338253d7e40604cce854d
X-GitHub-Login: mykiwi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/php/frankenphp/releases/tag/v1.13.3
https://github.com/php/frankenphp/releases/tag/v1.13.4

Fixes GHSA-5f4m-ff4w-g458
Fixes GHSA-rgpj-f2qx-xwhf
Fixes GHSA-cm3q-jw2q-9rh5
Fixes GHSA-8386-64gm-3m8q
Fixes GHSA-pmvg-8483-mw84
Fixes GHSA-h764-4wh7-m7j2
Fixes GHSA-x6j6-qv7w-fq3c

pkg-config is now needed on all platforms, as the cbrotli Go binding
resolves brotli through it.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/fr/frankenphp/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/fr/frankenphp/package.nix b/pkgs/by-name/fr/frankenphp/package.nix
index e4ad1ee794ea..49ddab5e5150 100644
--- a/pkgs/by-name/fr/frankenphp/package.nix
+++ b/pkgs/by-name/fr/frankenphp/package.nix
@@ -30,13 +30,13 @@ let
 in
 buildGo127Module (finalAttrs: {
   pname = "frankenphp";
-  version = "1.13.2";
+  version = "1.13.4";
 
   src = fetchFromGitHub {
     owner = "php";
     repo = "frankenphp";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-f9kDrUmlNXntEZepM7bCjeOpM9yW7yGu5c3Vu6W+SsY=";
+    hash = "sha256-o5/WWa9T5WnjpJV+PGXZWHtkghbiYNQhRzy37YANEnU=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/caddy";
@@ -44,7 +44,7 @@ buildGo127Module (finalAttrs: {
   # frankenphp requires C code that would be removed with `go mod tidy`
   # https://github.com/golang/go/issues/26366
   proxyVendor = true;
-  vendorHash = "sha256-ELSec+c6jITKWazfPNHdGExnXcupvSEwx/X2Tx7GQIU=";
+  vendorHash = "sha256-JAQL48CEwyGsCkrZis8Mi8Ewzxt4SoMe3BzV/m5J4J4=";
 
   buildInputs = [
     phpUnwrapped
@@ -54,9 +54,9 @@ buildGo127Module (finalAttrs: {
   ++ phpUnwrapped.buildInputs;
   nativeBuildInputs = [
     makeBinaryWrapper
+    pkg-config
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    pkg-config
     cctools
     darwin.autoSignDarwinBinariesHook
     libiconv
