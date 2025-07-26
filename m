From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] tailwindcss_4: build from source
Date: Sat, 26 Jul 2025 11:12:03 +0000
Message-ID: <428572.patch.e0dc4f124da6@nixpkgs.nixlore.dev>
In-Reply-To: <428572@nixpkgs.nixlore.dev>
References: <428572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428572/commits/e0dc4f124da6ff7a5360d1c789b18c947d8b3138
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/tailwindcss_4/package.nix   | 122 ++++++++++----------
 pkgs/servers/web-apps/plausible/default.nix |   4 +-
 2 files changed, 65 insertions(+), 61 deletions(-)

diff --git a/pkgs/by-name/ta/tailwindcss_4/package.nix b/pkgs/by-name/ta/tailwindcss_4/package.nix
index a7d0e41d6400..fd3ba67596fc 100644
--- a/pkgs/by-name/ta/tailwindcss_4/package.nix
+++ b/pkgs/by-name/ta/tailwindcss_4/package.nix
@@ -1,80 +1,84 @@
 {
   lib,
   stdenv,
-  fetchurl,
-  versionCheckHook,
-  autoPatchelfHook,
-  makeWrapper,
+  fetchFromGitHub,
+  cargo-tauri,
+  jq,
+  libsoup_3,
+  moreutils,
+  nodejs,
+  openssl,
+  pkg-config,
+  pnpm_9,
+  rustPlatform,
+  webkitgtk_4_1,
+  wrapGAppsHook3,
+  nix-update-script,
 }:
-let
-  version = "4.1.11";
-  inherit (stdenv.hostPlatform) system;
-  throwSystem = throw "tailwindcss has not been packaged for ${system} yet.";
 
-  plat =
-    {
-      aarch64-darwin = "macos-arm64";
-      aarch64-linux = "linux-arm64";
-      x86_64-darwin = "macos-x64";
-      x86_64-linux = "linux-x64";
-    }
-    .${system} or throwSystem;
+stdenv.mkDerivation (finalAttrs: {
+  pname = "tailwindcss";
+  version = "4.1.11";
 
-  hash =
-    {
-      aarch64-darwin = "sha256-9ZhLnABcPmeEHDOQbHp8kuheQF9h4Cnpu2LogN1mLnk=";
-      aarch64-linux = "sha256-BAmqQiKWn0f6b0Fg/lOH55v3Jp56/g6LIvdTLJjh0xQ=";
-      x86_64-darwin = "sha256-duJzJlBtENUOZbdReV8FN/kwTssQCr6DXsE4xBd084w=";
-      x86_64-linux = "sha256-ZIBbhK9CkuBD6m+G0kLxkcCsdTWcGkmEVd/mxkKv26s=";
-    }
-    .${system} or throwSystem;
-in
-stdenv.mkDerivation {
-  inherit version;
-  pname = "tailwindcss_4";
+  src = fetchFromGitHub {
+    owner = "tailwindlabs";
+    repo = "tailwindcss";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-QjgztsXB9tz95xcthQyFFoGmbrNaG0s9JcKd8CLD0Bk=";
+  };
 
-  src = fetchurl {
-    url =
-      "https://github.com/tailwindlabs/tailwindcss/releases/download/v${version}/tailwindcss-" + plat;
-    inherit hash;
+  pnpmDeps = pnpm_9.fetchDeps {
+    inherit (finalAttrs) src pname version;
+    fetcherVersion = 1;
+    hash = "sha256-6e1aDYGVKCIK/pBrT/sWNkErnVFDUX1GKg0govOldAI=";
   };
 
-  nativeBuildInputs = lib.optional stdenv.hostPlatform.isLinux autoPatchelfHook;
-  buildInputs = [ makeWrapper ];
+  #cargoRoot = "src-tauri";
+  #buildAndTestSubdir = finalAttrs.cargoRoot;
 
-  dontUnpack = true;
-  dontBuild = true;
-  dontStrip = true;
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit (finalAttrs)
+      pname
+      version
+      src
+      #cargoRoot
+      ;
+    hash = "sha256-MnNcndDbdqJNEISYCXy6TsN4+uk6/ahImAXX6XdBMWs=";
+  };
 
-  installPhase = ''
-    mkdir -p $out/bin
-    install -m755 $src $out/bin/tailwindcss
-  '';
+  nativeBuildInputs = [
+    #cargo-tauri.hook
+    jq
+    moreutils
+    nodejs
+    pkg-config
+    pnpm_9.configHook
+    rustPlatform.cargoSetupHook
+    wrapGAppsHook3
+  ];
 
-  # libstdc++.so.6 for @parcel/watcher
-  postFixup = ''
-    wrapProgram $out/bin/tailwindcss --prefix LD_LIBRARY_PATH : ${
-      lib.makeLibraryPath [ stdenv.cc.cc.lib ]
-    }
-  '';
+  buildInputs = [
+    libsoup_3
+    openssl
+    webkitgtk_4_1
+  ];
 
-  nativeInstallCheckInputs = [ versionCheckHook ];
-  doInstallCheck = true;
-  versionCheckProgram = "${placeholder "out"}/bin/tailwindcss";
-  versionCheckProgramArg = "--help";
+  #passthru.tests.helptext = runCommand "tailwindcss-test-helptext" { } ''
+  #  ${lib.getExe finalAttrs.finalPackage} --help > $out
+  #'';
+  passthru.updateScript = nix-update-script { };
 
-  passthru.updateScript = ./update.sh;
+  installPhase = ''
+    pnpm install
+  '';
 
   meta = {
-    description = "Command-line tool for the CSS framework with composable CSS classes, standalone v4 CLI";
-    homepage = "https://tailwindcss.com/blog/tailwindcss-v4";
+    description = "Command-line tool for the CSS framework with composable CSS classes, standalone CLI";
+    homepage = "https://tailwindcss.com/blog/standalone-cli";
     license = lib.licenses.mit;
     sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
-    maintainers = with lib.maintainers; [
-      adamcstephens
-      adamjhf
-    ];
+    maintainers = [ lib.maintainers.adamcstephens ];
     mainProgram = "tailwindcss";
     platforms = lib.platforms.darwin ++ lib.platforms.linux;
   };
-}
+})
diff --git a/pkgs/servers/web-apps/plausible/default.nix b/pkgs/servers/web-apps/plausible/default.nix
index d09d5c0230a3..b923beea725d 100644
--- a/pkgs/servers/web-apps/plausible/default.nix
+++ b/pkgs/servers/web-apps/plausible/default.nix
@@ -10,7 +10,7 @@
   npm-lockfile-fix,
   nix-update-script,
   brotli,
-  tailwindcss_3,
+  tailwindcss_4,
   esbuild,
   ...
 }:
@@ -160,7 +160,7 @@ beamPackages.mixRelease rec {
     cp -r ${tracker} tracker
 
     cat >> config/config.exs <<EOF
-    config :tailwind, path: "${lib.getExe tailwindcss_3}"
+    config :tailwind, path: "${lib.getExe tailwindcss_4}"
     config :esbuild, path: "${lib.getExe esbuild}"
     EOF
   '';
