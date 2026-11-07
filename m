From: =?utf-8?q?L=C3=A1szl=C3=B3_Kupcsik?= <dev@biobits.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] arf: fix build with system libs
Date: Sat, 07 Nov 2026 21:05:02 +0000
Message-ID: <584690.patch.f8d7778896ad@nixpkgs.nixlore.dev>
In-Reply-To: <584690@nixpkgs.nixlore.dev>
References: <584690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584690/commits/f8d7778896adcb6a29079459fd53b085fdc34f05
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> rustPlatform.cargoSetupHook` now forces several common C libraries to
be linked to the Nixpkgs library rather than the vendored library.
---
 pkgs/by-name/ar/arf/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/ar/arf/package.nix b/pkgs/by-name/ar/arf/package.nix
index f0ccae9d1333..f9a121e56d9c 100644
--- a/pkgs/by-name/ar/arf/package.nix
+++ b/pkgs/by-name/ar/arf/package.nix
@@ -8,6 +8,8 @@
   coreutils,
   writableTmpDirAsHomeHook,
   air-formatter,
+  pkg-config,
+  sqlite,
   versionCheckHook,
   nix-update-script,
 }:
@@ -35,6 +37,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
       --replace-fail '/usr/bin/env' '${lib.getExe' coreutils "env"}'
   '';
 
+  nativeBuildInputs = [ pkg-config ];
+
   # The tests spawn R and the R packages `dplyr`/`askpass` (plus their
   # transitive dependencies). `R` in `buildInputs` is needed so that R's setup
   # hook populates `R_LIBS_SITE`; `R` in `nativeCheckInputs` is needed so that
@@ -43,6 +47,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     R
     rPackages.askpass
     rPackages.dplyr
+    sqlite
   ];
 
   nativeCheckInputs = [
