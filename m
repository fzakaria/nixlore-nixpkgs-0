From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] stirling-pdf-desktop: init at 2.1.5
Date: Fri, 16 Jan 2026 12:08:50 +0000
Message-ID: <480680.patch.d08c1217c823@nixpkgs.nixlore.dev>
In-Reply-To: <480680@nixpkgs.nixlore.dev>
References: <480680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480680/commits/d08c1217c8231bf20d4b7cf49a0155b0ea058da9
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stirling-pdf/package.nix | 110 +++++++++++++++++++----
 pkgs/top-level/all-packages.nix          |   8 ++
 2 files changed, 102 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/st/stirling-pdf/package.nix b/pkgs/by-name/st/stirling-pdf/package.nix
index 75288abaa20f..d69126ab5024 100644
--- a/pkgs/by-name/st/stirling-pdf/package.nix
+++ b/pkgs/by-name/st/stirling-pdf/package.nix
@@ -2,19 +2,36 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  gradle_8,
   fetchNpmDeps,
+  rustPlatform,
+
+  cargo,
+  cargo-tauri,
+  gradle_8,
+  makeBinaryWrapper,
   nodejs,
   npmHooks,
-  makeWrapper,
+  pkg-config,
+  wrapGAppsHook3,
+
+  glib-networking,
   jre,
+  libsoup_3,
+  openssl,
+  webkitgtk_4_1,
+
+  isDesktopVariant, # set in all-packages.nix
+  buildWithFrontend ? !isDesktopVariant,
 }:
 
+# you may only toggle this when building the server
+assert isDesktopVariant -> !buildWithFrontend;
+
 let
   gradle = gradle_8;
 in
 stdenv.mkDerivation (finalAttrs: {
-  pname = "stirling-pdf";
+  pname = "stirling-pdf" + lib.optionalString isDesktopVariant "-desktop";
   version = "2.1.5";
 
   src = fetchFromGitHub {
@@ -32,13 +49,25 @@ stdenv.mkDerivation (finalAttrs: {
   npmRoot = "frontend";
 
   npmDeps = fetchNpmDeps {
-    name = "stirling-pdf-${finalAttrs.version}-npm-deps";
-    inherit (finalAttrs) src;
+    name = "${finalAttrs.pname}-${finalAttrs.version}-npm-deps";
+    inherit (finalAttrs) src patches;
     postPatch = "cd ${finalAttrs.npmRoot}";
     hash = "sha256-379iWiMHHZfPDZ4ks4dchjdLekARS8KgZdjITWU6WMg=";
   };
 
-  env.PUPPETEER_SKIP_DOWNLOAD = "1";
+  cargoRoot = "frontend/src-tauri";
+  buildAndTestSubdir = finalAttrs.cargoRoot;
+
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit (finalAttrs)
+      pname
+      version
+      src
+      patches
+      cargoRoot
+      ;
+    hash = "sha256-ZfXLHjf1ufqtmTF+GXfWrGAoEK8JlFw/z1F8fKYerTU=";
+  };
 
   mitmCache = gradle.fetchDeps {
     inherit (finalAttrs) pname;
@@ -47,26 +76,60 @@ stdenv.mkDerivation (finalAttrs: {
 
   __darwinAllowLocalNetworking = true;
 
+  # we'll trigger it manually in postBuild
+  dontTauriBuild = true;
+
+  env.PUPPETEER_SKIP_DOWNLOAD = "1";
+
   # disable spotless because it tries to fetch files not in deps.json
   # and also because it slows down the build process
   gradleFlags = [
     "-x"
     "spotlessApply"
     "-DDISABLE_ADDITIONAL_FEATURES=true"
-    "-PbuildWithFrontend=true"
-  ];
+  ]
+  ++ lib.optionals buildWithFrontend [ "-PbuildWithFrontend=true" ];
 
   doCheck = true;
 
   nativeBuildInputs = [
-    nodejs
-    npmHooks.npmConfigHook
     gradle
     gradle.jdk # one of the tests also require that the `java` command is available on the command line
-    makeWrapper
+    makeBinaryWrapper
+  ]
+  ++ lib.optionals (buildWithFrontend || isDesktopVariant) [
+    nodejs
+    npmHooks.npmConfigHook
+  ]
+  ++ lib.optionals isDesktopVariant [
+    cargo
+    cargo-tauri.hook
+    rustPlatform.cargoSetupHook
+  ]
+  ++ lib.optionals (isDesktopVariant && stdenv.hostPlatform.isLinux) [
+    pkg-config
+    wrapGAppsHook3
+  ];
+
+  buildInputs = lib.optionals (isDesktopVariant && stdenv.hostPlatform.isLinux) [
+    glib-networking
+    libsoup_3
+    openssl
+    webkitgtk_4_1
   ];
 
-  installPhase = ''
+  postBuild = lib.optionalString isDesktopVariant ''
+    install -Dm644 ./app/core/build/libs/stirling-pdf-*.jar -t ./frontend/src-tauri/libs
+    mkdir -p ./frontend/src-tauri/runtime/
+    ln -s ${jre} ./frontend/src-tauri/runtime/jre
+
+    # Unset these, since tauriBuildHook would recursively call them
+    unset preBuild postBuild
+    tauriBuildHook
+  '';
+
+  # we use the installPhase from cargo-tauri-hook when we're building the desktop variant
+  installPhase = lib.optionalString (!isDesktopVariant) ''
     runHook preInstall
 
     install -Dm644 ./app/core/build/libs/stirling-pdf-*.jar $out/share/stirling-pdf/Stirling-PDF.jar
@@ -76,19 +139,34 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
+  # tauri installs the jre without preserving symlinks
+  # so we just symlink it again into the install location
+  # on darwin, we also create a wrapper for the binary inside the app bundle
+  postInstall = lib.optionalString isDesktopVariant ''
+    res_dir="$out/lib/Stirling-PDF/"
+    ${lib.optionalString stdenv.hostPlatform.isDarwin ''
+      res_dir="$out/Applications/Stirling-PDF.app/Contents/Resources"
+      makeWrapper "$out/Applications/Stirling-PDF.app/Contents/MacOS/stirling-pdf" "$out/bin/stirling-pdf"
+    ''}
+    rm -r "$res_dir/runtime/jre"
+    ln -s ${jre} "$res_dir/runtime/jre"
+  '';
+
   passthru.updateScript = ./update.sh;
 
   meta = {
     changelog = "https://github.com/Stirling-Tools/Stirling-PDF/releases/tag/v${finalAttrs.version}";
-    description = "Locally hosted web application that allows you to perform various operations on PDF files";
+    description =
+      "Powerful, open-source PDF editing platform "
+      + (if isDesktopVariant then "runnable as a desktop app" else "hostable as a web app");
     homepage = "https://github.com/Stirling-Tools/Stirling-PDF";
     license = lib.licenses.mit;
-    mainProgram = "Stirling-PDF";
+    mainProgram = if isDesktopVariant then "stirling-pdf" else "Stirling-PDF";
     maintainers = with lib.maintainers; [ tomasajt ];
-    platforms = jre.meta.platforms;
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
     sourceProvenance = with lib.sourceTypes; [
       fromSource
-      binaryBytecode # deps
+      binaryBytecode # java deps
     ];
   };
 })
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1ce0720b47d2..0b3255dec37e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3798,6 +3798,14 @@ with pkgs;
 
   spoof-mac = python3Packages.callPackage ../tools/networking/spoof-mac { };
 
+  stirling-pdf = callPackage ../by-name/st/stirling-pdf/package.nix {
+    isDesktopVariant = false;
+  };
+
+  stirling-pdf-desktop = callPackage ../by-name/st/stirling-pdf/package.nix {
+    isDesktopVariant = true;
+  };
+
   stm32loader = with python3Packages; toPythonApplication stm32loader;
 
   solc-select = with python3Packages; toPythonApplication solc-select;
