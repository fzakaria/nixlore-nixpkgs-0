From: "Colorman" <foss@colorman.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] speed-cloudflare-cli: switch to buildNpmPackage
Date: Wed, 27 May 2026 15:09:29 +0000
Message-ID: <524884.patch.638de8118312@nixpkgs.nixlore.dev>
In-Reply-To: <524884@nixpkgs.nixlore.dev>
References: <524884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524884/commits/638de811831293540f9a5ebb50353b13361181a0
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit cfa6db541107998cd8e1dd356628d2779d19eabf)
---
 .../sp/speed-cloudflare-cli/package.nix       | 23 +++++++++++--------
 1 file changed, 13 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/sp/speed-cloudflare-cli/package.nix b/pkgs/by-name/sp/speed-cloudflare-cli/package.nix
index 93c23291faf3..cdb4f20622d1 100644
--- a/pkgs/by-name/sp/speed-cloudflare-cli/package.nix
+++ b/pkgs/by-name/sp/speed-cloudflare-cli/package.nix
@@ -1,10 +1,12 @@
 {
   lib,
+  buildNpmPackage,
   fetchFromGitHub,
-  stdenv,
+  applyPatches,
+  fetchpatch,
   nodejs,
 }:
-stdenv.mkDerivation {
+buildNpmPackage {
   pname = "speed-cloudflare-cli";
   version = "2.0.3-unstable-2025-07-31";
 
@@ -15,17 +17,18 @@ stdenv.mkDerivation {
     sha256 = "sha256-kJ//zXBW2IQ5V5dJfAm8iGxf9QILH0uloNYiwG3pTe4=";
   };
 
-  nativeBuildInputs = [ nodejs ];
+  postInstall = ''
+    mkdir -p "$out/bin"
 
-  installPhase = ''
-    mkdir -p $out/bin
+    # Create an executable wrapper
+    makeWrapper ${lib.getExe nodejs} "$out/bin/speed-cloudflare-cli" \
+      --add-flags "$out/lib/node_modules/speed-cloudflare-cli/cli.js"
+  '';
 
-    install -Dm755 $src/cli.js $out/bin/speed-cloudflare-cli
-    install -Dm644 $src/chalk.js $out/bin/chalk.js
-    install -Dm644 $src/stats.js $out/bin/stats.js
+  npmDepsHash = "sha256-CoirJgdpF9WEgbaXQbq5QlRO9wstZbNxIW2L1cJ+nXg=";
 
-    patchShebangs $out/bin/speed-cloudflare-cli
-  '';
+  dontBuild = true;
+  dontNpmBuild = true;
 
   meta = {
     description = "Measure the speed and consistency of your internet connection using speed.cloudflare.com";
