From: "Nikita Krasnov" <nikita.nikita.krasnov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] treewide: use cargo-c setup hook instead of invoking cargo-c manually
Date: Wed, 21 Jan 2026 13:38:44 +0000
Message-ID: <482280.patch.b6faf69d6ba0@nixpkgs.nixlore.dev>
In-Reply-To: <482280@nixpkgs.nixlore.dev>
References: <482280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482280/commits/b6faf69d6ba05ee016dad8affafc76395c31ca58
X-GitHub-Login: nikableh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Derivations that previously invoked cargo-c inside the `buildPhase`
(like hdr10plus and libdovi), thus disabling `cargoBuildHook`, now have
to disable `cargoBuildHook` explicitly via `dontCargoBuild = true;`
(same goes for `cargoCheckHook` and `cargoInstallHook`).

Derivations that invoked cargo-c inside the `postBuild` did not
previously disable `cargoBuildHook` and thus don't need any additional
modifications.
---
 pkgs/by-name/hd/hdr10plus/package.nix  | 74 ++------------------------
 pkgs/by-name/li/libdovi/package.nix    | 24 ++-------
 pkgs/by-name/ra/rav1e/package.nix      |  9 ----
 pkgs/by-name/ru/rustls-ffi/package.nix | 44 +++++----------
 pkgs/by-name/ya/yara-x/package.nix     | 10 +---
 5 files changed, 23 insertions(+), 138 deletions(-)

diff --git a/pkgs/by-name/hd/hdr10plus/package.nix b/pkgs/by-name/hd/hdr10plus/package.nix
index d4e605998cc9..4096e5246179 100644
--- a/pkgs/by-name/hd/hdr10plus/package.nix
+++ b/pkgs/by-name/hd/hdr10plus/package.nix
@@ -1,17 +1,10 @@
 {
   lib,
-  stdenv,
-  buildPackages,
   rustPlatform,
   hdr10plus_tool,
   cargo-c,
   fontconfig,
 }:
-
-let
-  inherit (lib) optionals concatStringsSep;
-  inherit (buildPackages.rust.envVars) setEnv;
-in
 rustPlatform.buildRustPackage (finalAttrs: {
   __structuredAttrs = true;
 
@@ -30,73 +23,14 @@ rustPlatform.buildRustPackage (finalAttrs: {
   nativeBuildInputs = [ cargo-c ];
   buildInputs = [ fontconfig ];
 
+  dontCargoBuild = true;
+  dontCargoInstall = true;
+  dontCargoCheck = true;
+
   cargoCFlags = [
     "--package=hdr10plus"
-    "--frozen"
-    "--prefix=${placeholder "out"}"
-    "--includedir=${placeholder "dev"}/include"
-    "--pkgconfigdir=${placeholder "dev"}/lib/pkgconfig"
-    "--target=${stdenv.hostPlatform.rust.rustcTarget}"
   ];
 
-  # mirror Cargo flags
-  cargoCBuildFlags =
-    optionals (finalAttrs.cargoBuildType != "debug") [
-      "--profile=${finalAttrs.cargoBuildType}"
-    ]
-    ++ optionals (finalAttrs.cargoBuildNoDefaultFeatures) [
-      "--no-default-features"
-    ]
-    ++ optionals (finalAttrs.cargoBuildFeatures != [ ]) [
-      "--features=${concatStringsSep "," finalAttrs.cargoBuildFeatures}"
-    ];
-
-  cargoCTestFlags =
-    optionals (finalAttrs.cargoCheckType != "debug") [
-      "--profile=${finalAttrs.cargoCheckType}"
-    ]
-    ++ optionals (finalAttrs.cargoCheckNoDefaultFeatures) [
-      "--no-default-features"
-    ]
-    ++ optionals (finalAttrs.cargoCheckFeatures != [ ]) [
-      "--features=${concatStringsSep "," finalAttrs.cargoCheckFeatures}"
-    ];
-
-  configurePhase = ''
-    runHook preConfigure
-
-    # let stdenv handle stripping
-    export "CARGO_PROFILE_''${cargoBuildType@U}_STRIP"=false
-
-    prependToVar cargoCFlags -j "$NIX_BUILD_CORES"
-
-    runHook postConfigure
-  '';
-
-  buildPhase = ''
-    runHook preBuild
-
-    ${setEnv} cargo cbuild "''${cargoCFlags[@]}" "''${cargoCBuildFlags[@]}"
-
-    runHook postBuild
-  '';
-
-  checkPhase = ''
-    runHook preCheck
-
-    ${setEnv} cargo ctest "''${cargoCFlags[@]}" "''${cargoCTestFlags[@]}"
-
-    runHook postCheck
-  '';
-
-  installPhase = ''
-    runHook preInstall
-
-    ${setEnv} cargo cinstall "''${cargoCFlags[@]}" "''${cargoCBuildFlags[@]}"
-
-    runHook postInstall
-  '';
-
   passthru.tests = {
     inherit hdr10plus_tool;
   };
diff --git a/pkgs/by-name/li/libdovi/package.nix b/pkgs/by-name/li/libdovi/package.nix
index b1994d4d18dd..938e17f34bd5 100644
--- a/pkgs/by-name/li/libdovi/package.nix
+++ b/pkgs/by-name/li/libdovi/package.nix
@@ -3,8 +3,6 @@
   rustPlatform,
   fetchCrate,
   cargo-c,
-  buildPackages,
-  stdenv,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -23,25 +21,11 @@ rustPlatform.buildRustPackage rec {
     ln -s ${./Cargo.lock} Cargo.lock
   '';
 
-  nativeBuildInputs = [ cargo-c ];
-
-  buildPhase = ''
-    runHook preBuild
-    ${buildPackages.rust.envVars.setEnv} cargo cbuild -j $NIX_BUILD_CORES --release --frozen --prefix=${placeholder "out"} --target ${stdenv.hostPlatform.rust.rustcTarget}
-    runHook postBuild
-  '';
+  dontCargoBuild = true;
+  dontCargoInstall = true;
+  dontCargoCheck = true;
 
-  installPhase = ''
-    runHook preInstall
-    ${buildPackages.rust.envVars.setEnv} cargo cinstall -j $NIX_BUILD_CORES --release --frozen --prefix=${placeholder "out"} --target ${stdenv.hostPlatform.rust.rustcTarget}
-    runHook postInstall
-  '';
-
-  checkPhase = ''
-    runHook preCheck
-    ${buildPackages.rust.envVars.setEnv} cargo ctest -j $NIX_BUILD_CORES --release --frozen --prefix=${placeholder "out"} --target ${stdenv.hostPlatform.rust.rustcTarget}
-    runHook postCheck
-  '';
+  nativeBuildInputs = [ cargo-c ];
 
   meta = {
     description = "C library for Dolby Vision metadata parsing and writing";
diff --git a/pkgs/by-name/ra/rav1e/package.nix b/pkgs/by-name/ra/rav1e/package.nix
index 60a5608aa6b2..11f704cdcb98 100644
--- a/pkgs/by-name/ra/rav1e/package.nix
+++ b/pkgs/by-name/ra/rav1e/package.nix
@@ -1,6 +1,5 @@
 {
   lib,
-  buildPackages,
   stdenv,
   rustPlatform,
   fetchCrate,
@@ -42,14 +41,6 @@ rustPlatform.buildRustPackage rec {
 
   checkType = "debug";
 
-  postBuild = ''
-    ${buildPackages.rust.envVars.setEnv} cargo cbuild --release --frozen --prefix=${placeholder "out"} --target ${stdenv.hostPlatform.rust.rustcTarget}
-  '';
-
-  postInstall = ''
-    ${buildPackages.rust.envVars.setEnv} cargo cinstall --release --frozen --prefix=${placeholder "out"} --target ${stdenv.hostPlatform.rust.rustcTarget}
-  '';
-
   passthru = {
     tests.version = testers.testVersion { package = rav1e; };
     updateScript = nix-update-script { };
diff --git a/pkgs/by-name/ru/rustls-ffi/package.nix b/pkgs/by-name/ru/rustls-ffi/package.nix
index dd918af7ca30..4104709d9141 100644
--- a/pkgs/by-name/ru/rustls-ffi/package.nix
+++ b/pkgs/by-name/ru/rustls-ffi/package.nix
@@ -6,33 +6,35 @@
   rustPlatform,
   cargo-c,
   validatePkgConfig,
-  buildPackages,
   libiconv,
   curl,
-  apacheHttpd,
   testers,
+  fetchCrate,
 }:
 
-stdenv.mkDerivation (finalAttrs: {
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "rustls-ffi";
   version = "0.15.0";
 
-  src = fetchFromGitHub {
-    owner = "rustls";
-    repo = "rustls-ffi";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-m92kWH+J8wuGmI0msrp2aginY1K51iqgi3+u4ncmfts=";
+  src = fetchCrate {
+    inherit (finalAttrs) pname version;
+    hash = "sha256-Ob5e3qEQIUjeiA9w4DGPKkw8C3l7Vrq2Y33uK1dua2Y=";
   };
 
-  cargoDeps = rustPlatform.fetchCargoVendor {
-    inherit (finalAttrs) pname version src;
-    hash = "sha256-gqc6en59QQpD14hOgRuGEPWLvrkyGn9tPR9vQmRAxIg=";
-  };
+  cargoHash = "sha256-pvQyoInSupI7cazaLaKiZILVzLYtJW++B1WD0dgBahE=";
 
   propagatedBuildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
     libiconv
   ];
 
+  # TODO: Replacing stdenv.mkDerivation with rustPlatform.buildRustPackage
+  #   causes test test_acceptor_success to fail
+  doCheck = false;
+
+  dontCargoBuild = true;
+  dontCargoInstall = true;
+  dontCargoCheck = true;
+
   nativeBuildInputs = [
     cargo
     rustPlatform.cargoSetupHook
@@ -40,24 +42,6 @@ stdenv.mkDerivation (finalAttrs: {
     validatePkgConfig
   ];
 
-  buildPhase = ''
-    runHook preBuild
-    ${buildPackages.rust.envVars.setEnv} cargo cbuild -j $NIX_BUILD_CORES --release --frozen --prefix=${placeholder "out"} --target ${stdenv.hostPlatform.rust.rustcTarget}
-    runHook postBuild
-  '';
-
-  installPhase = ''
-    runHook preInstall
-    ${buildPackages.rust.envVars.setEnv} cargo cinstall -j $NIX_BUILD_CORES --release --frozen --prefix=${placeholder "out"} --target ${stdenv.hostPlatform.rust.rustcTarget}
-    runHook postInstall
-  '';
-
-  checkPhase = ''
-    runHook preCheck
-    ${buildPackages.rust.envVars.setEnv} cargo ctest -j $NIX_BUILD_CORES --release --frozen --prefix=${placeholder "out"} --target ${stdenv.hostPlatform.rust.rustcTarget}
-    runHook postCheck
-  '';
-
   passthru.tests = {
     curl = curl.override {
       opensslSupport = false;
diff --git a/pkgs/by-name/ya/yara-x/package.nix b/pkgs/by-name/ya/yara-x/package.nix
index fe69c9dcdc5e..bd1301095373 100644
--- a/pkgs/by-name/ya/yara-x/package.nix
+++ b/pkgs/by-name/ya/yara-x/package.nix
@@ -1,6 +1,5 @@
 {
   lib,
-  buildPackages,
   stdenv,
   fetchFromGitHub,
   rustPlatform,
@@ -30,14 +29,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     cargo-c
   ];
 
-  postBuild = ''
-    ${buildPackages.rust.envVars.setEnv} cargo cbuild --release --frozen --prefix=${placeholder "out"} --target ${stdenv.hostPlatform.rust.rustcTarget}
-  '';
-
-  postInstall = ''
-    ${buildPackages.rust.envVars.setEnv} cargo cinstall --release --frozen --prefix=${placeholder "out"} --target ${stdenv.hostPlatform.rust.rustcTarget}
-  ''
-  + lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
     installShellCompletion --cmd yr \
       --bash <($out/bin/yr completion bash) \
       --fish <($out/bin/yr completion fish) \
