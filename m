From: "Nicola Squartini" <tensor5@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bitbox: 4.52.0 -> 4.53.0
Date: Fri, 20 Nov 2026 17:57:22 +0000
Message-ID: <590939.patch.df1c9e3bfb3d@nixpkgs.nixlore.dev>
In-Reply-To: <590939@nixpkgs.nixlore.dev>
References: <590939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590939/commits/df1c9e3bfb3dfc7f8a4afbe5721e7fe50bdb8bbd
X-GitHub-Login: tensor5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bi/bitbox/breez-sdk-spark.nix | 8 ++++----
 pkgs/by-name/bi/bitbox/package.nix         | 8 +++++---
 2 files changed, 9 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/bi/bitbox/breez-sdk-spark.nix b/pkgs/by-name/bi/bitbox/breez-sdk-spark.nix
index 10533188d8c1..9a19f2ee4667 100644
--- a/pkgs/by-name/bi/bitbox/breez-sdk-spark.nix
+++ b/pkgs/by-name/bi/bitbox/breez-sdk-spark.nix
@@ -12,16 +12,16 @@
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "breez-sdk-spark";
   # Must match github.com/breez/breez-sdk-spark-go in BitBox's go.mod.
-  version = "0.25.0";
+  version = "0.28.0";
 
   src = fetchFromGitHub {
     owner = "breez";
     repo = "spark-sdk";
     tag = finalAttrs.version;
-    hash = "sha256-dNJjdzAxm5tjeM5DTozOat7QH6oRz0lgNvN802mppAM=";
+    hash = "sha256-x8lRqroW5Y3x39jcKF8MNeSMCT/hWMux6Bs6StRuQUY=";
   };
 
-  cargoHash = "sha256-Dfok3pCFqPLrtx9mV8AshyZ2cGOPUTo/aIzudIPihE8=";
+  cargoHash = "sha256-r7VIeYVXNx2ObUAXxAqncbsr2x16EOvjAy+l5MU/GjE=";
 
   # Let the Nix linker wrapper set RPATHs without retaining the Rust toolchain.
   env.CARGO_PROFILE_RELEASE_RPATH = "false";
@@ -38,7 +38,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoBuildFlags = [
     "-p"
-    "breez-sdk-bindings"
+    "breez-sdk-spark-bindings"
     "--lib"
   ];
 
diff --git a/pkgs/by-name/bi/bitbox/package.nix b/pkgs/by-name/bi/bitbox/package.nix
index fcf420a55459..d59ae5cff635 100644
--- a/pkgs/by-name/bi/bitbox/package.nix
+++ b/pkgs/by-name/bi/bitbox/package.nix
@@ -10,6 +10,7 @@
   qt5,
   qt6,
   udevCheckHook,
+  wrapGAppsHook3,
 }:
 
 let
@@ -24,14 +25,14 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "bitbox";
-  version = "4.52.0";
+  version = "4.53.0";
 
   src = fetchFromGitHub {
     owner = "BitBoxSwiss";
     repo = "bitbox-wallet-app";
     tag = "v${version}";
     fetchSubmodules = true;
-    hash = "sha256-urQjnrBcqTwP+xpcM0L8IpE/Vc+CQiN/2hE5jlBnzdU=";
+    hash = "sha256-mTQRh5GkEDLZpDi07q3V2cXjlY4khM3aZ3z321iYjfQ=";
   };
 
   postPatch = ''
@@ -51,7 +52,7 @@ stdenv.mkDerivation rec {
     inherit version;
     inherit src;
     sourceRoot = "${src.name}/frontends/web";
-    npmDepsHash = "sha256-G8ZhBG9zdiFvkMVgjLFJcbFFpbqh6+q1xezv9fwwaAg=";
+    npmDepsHash = "sha256-OPIlmPvlt2Ellxiin5VKl2SqGQB5mwd7euEL+zkIS60=";
     installPhase = "cp -r build $out";
   };
 
@@ -93,6 +94,7 @@ stdenv.mkDerivation rec {
     qt6.wrapQtAppsHook
     rcc
     udevCheckHook
+    wrapGAppsHook3
   ];
 
   doInstallCheck = true;
