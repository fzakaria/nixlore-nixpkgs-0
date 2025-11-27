From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sapling: use Python 3.13
Date: Thu, 27 Nov 2025 20:51:02 +0000
Message-ID: <465735.patch.616ebd62e00d@nixpkgs.nixlore.dev>
In-Reply-To: <465735@nixpkgs.nixlore.dev>
References: <465735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465735/commits/616ebd62e00dddf9e7cc0a01d9ad63d0eb7c6771
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sa/sapling/package.nix | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/sa/sapling/package.nix b/pkgs/by-name/sa/sapling/package.nix
index b47d8078a512..f7a6bb314eb7 100644
--- a/pkgs/by-name/sa/sapling/package.nix
+++ b/pkgs/by-name/sa/sapling/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   stdenv,
-  python311Packages,
+  python3Packages,
   fetchFromGitHub,
   fetchurl,
   cargo,
@@ -33,7 +33,7 @@ let
   # compilation, which doesn't work on macOS anyway so we can just stub it
   # on macOS.
   #
-  # See https://github.com/NixOS/nixpkgs/pull/198311#issuecomment-1326894295
+  # See https://github.com/NixOS/nixpkgs/pull/1983#issuecomment-1326894295
   myCargoSetupHook = rustPlatform.cargoSetupHook.overrideAttrs (old: {
     cargoConfig = lib.optionalString (!stdenv.hostPlatform.isDarwin) old.cargoConfig;
   });
@@ -78,7 +78,7 @@ let
       substituteInPlace build-tar.py \
         --replace-fail 'run(yarn + ["--cwd", src_join(), "install", "--prefer-offline"])' 'pass'
 
-      ${python311Packages.python}/bin/python3 build-tar.py \
+      ${python3Packages.python}/bin/python3 build-tar.py \
         --output isl-dist.tar.xz \
         --yarn 'yarn --offline --frozen-lockfile --ignore-engines --ignore-scripts --no-progress'
 
@@ -96,7 +96,7 @@ let
   };
 in
 # Builds the main `sl` binary and its Python extensions
-python311Packages.buildPythonApplication {
+python3Packages.buildPythonApplication {
   format = "setuptools";
   pname = "sapling";
   inherit src version;
@@ -161,6 +161,11 @@ python311Packages.buildPythonApplication {
     libiconv
   ];
 
+  dependencies = with python3Packages; [
+    standard-pipes
+    standard-uu
+  ];
+
   HGNAME = "sl";
   SAPLING_OSS_BUILD = "true";
   SAPLING_VERSION_HASH = versionHash;
