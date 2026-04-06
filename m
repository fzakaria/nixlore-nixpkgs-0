From: "Vlad Petrov" <ejiek@tpobeh.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pomerium: build UI with buildNpmPackage
Date: Mon, 06 Apr 2026 20:27:07 +0000
Message-ID: <507368.patch.1fd3660345da@nixpkgs.nixlore.dev>
In-Reply-To: <507368@nixpkgs.nixlore.dev>
References: <507368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507368/commits/1fd3660345da5287b6c2d1d95428704c326e09df
X-GitHub-Login: ejiektpobehuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/pomerium/package.nix | 23 +++--------------------
 1 file changed, 3 insertions(+), 20 deletions(-)

diff --git a/pkgs/by-name/po/pomerium/package.nix b/pkgs/by-name/po/pomerium/package.nix
index 438bfee412cc..b20af9ce8526 100644
--- a/pkgs/by-name/po/pomerium/package.nix
+++ b/pkgs/by-name/po/pomerium/package.nix
@@ -1,12 +1,9 @@
 {
-  stdenv,
   buildGoModule,
+  buildNpmPackage,
   fetchFromGitHub,
   lib,
   envoy,
-  npmHooks,
-  fetchNpmDeps,
-  nodejs,
   nixosTests,
   pomerium-cli,
 }:
@@ -31,26 +28,12 @@ buildGoModule rec {
 
   vendorHash = "sha256-EYXmeS4jtueI9FwVQdMlsYX3CSRGH9Dft0Syf88nf7o=";
 
-  ui = stdenv.mkDerivation {
+  ui = buildNpmPackage {
     pname = "pomerium-ui";
     inherit version;
     src = "${src}/ui";
 
-    npmDeps = fetchNpmDeps {
-      src = "${src}/ui";
-      hash = "sha256-2fzINp3LBPHPJlzJnUggPWUZHrjuX9TYPD2XvioonSw=";
-    };
-
-    nativeBuildInputs = [
-      npmHooks.npmConfigHook
-      nodejs
-    ];
-
-    buildPhase = ''
-      runHook preBuild
-      npm run build
-      runHook postBuild
-    '';
+    npmDepsHash = "sha256-2fzINp3LBPHPJlzJnUggPWUZHrjuX9TYPD2XvioonSw=";
 
     installPhase = ''
       runHook preInstall
