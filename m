From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] agent-browser: use finalAttrs for dashboard
Date: Sat, 17 Oct 2026 02:11:55 +0000
Message-ID: <575085.patch.2b7c27ff09be@nixpkgs.nixlore.dev>
In-Reply-To: <575085@nixpkgs.nixlore.dev>
References: <575085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575085/commits/2b7c27ff09be5e9dd0cf1e7481e499a8b5812876
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ag/agent-browser/package.nix | 118 +++++++++++-----------
 1 file changed, 57 insertions(+), 61 deletions(-)

diff --git a/pkgs/by-name/ag/agent-browser/package.nix b/pkgs/by-name/ag/agent-browser/package.nix
index 9831fbb0d3b7..f0294a2a4caf 100644
--- a/pkgs/by-name/ag/agent-browser/package.nix
+++ b/pkgs/by-name/ag/agent-browser/package.nix
@@ -12,75 +12,20 @@
   which,
   writableTmpDirAsHomeHook,
 }:
-
 let
   pnpm = pnpm_11;
-
+in
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "agent-browser";
   version = "0.38.2";
 
   src = fetchFromGitHub {
     owner = "vercel-labs";
     repo = "agent-browser";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-PNIQvTMYqcu8hS1TOiXJtVEYTmFJdRv1nu0T5nG3MlE=";
   };
 
-  # The Rust CLI embeds the dashboard UI via RustEmbed at compile time.
-  # Build the Next.js static export so it can be placed at the expected path.
-  dashboard = stdenv.mkDerivation {
-    pname = "agent-browser-dashboard";
-    inherit version src;
-
-    nativeBuildInputs = [
-      nodejs
-      pnpm
-      pnpmConfigHook
-    ];
-
-    __darwinAllowLocalNetworking = true;
-
-    pnpmDeps = fetchPnpmDeps {
-      pname = "agent-browser-dashboard";
-      inherit version src pnpm;
-      pnpmWorkspaces = [ "dashboard" ];
-      fetcherVersion = 4;
-      hash = "sha256-X9kDzM6/LqBMMHhR9KEw+M2xH3yUJu2y4o26WLjNdAE=";
-    };
-
-    pnpmWorkspaces = [ "dashboard" ];
-
-    # Replace Google Fonts fetch with a local font from nixpkgs since the
-    # Nix sandbox has no network access.
-    postPatch = ''
-      substituteInPlace packages/dashboard/src/app/layout.tsx --replace-fail \
-        '{ Geist } from "next/font/google"' \
-        'localFont from "next/font/local"'
-
-      substituteInPlace packages/dashboard/src/app/layout.tsx --replace-fail \
-        'Geist({ subsets: ["latin"], variable: "--font-sans" })' \
-        'localFont({ src: "./Geist-Regular.otf", variable: "--font-sans" })'
-
-      cp "${geist-font}/share/fonts/opentype/Geist-Regular.otf" \
-        packages/dashboard/src/app/Geist-Regular.otf
-    '';
-
-    buildPhase = ''
-      runHook preBuild
-      pnpm --filter dashboard build
-      runHook postBuild
-    '';
-
-    installPhase = ''
-      runHook preInstall
-      cp -r packages/dashboard/out $out
-      runHook postInstall
-    '';
-  };
-in
-rustPlatform.buildRustPackage (finalAttrs: {
-  pname = "agent-browser";
-  inherit version src;
-
   sourceRoot = "${finalAttrs.src.name}/cli";
 
   cargoHash = "sha256-RaIiFKYBt00kqodNoz3NlC7qnko+buvYB7w7mB1cHI8=";
@@ -88,7 +33,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   # Place the pre-built dashboard where RustEmbed expects it
   postUnpack = ''
     chmod u+w source/packages/dashboard
-    cp -r ${dashboard} source/packages/dashboard/out
+    cp -r ${finalAttrs.passthru.dashboard} source/packages/dashboard/out
   '';
 
   # `which_exists` spawns the external `which` binary at runtime to probe
@@ -116,7 +61,58 @@ rustPlatform.buildRustPackage (finalAttrs: {
   '';
 
   passthru = {
-    inherit dashboard;
+    # The Rust CLI embeds the dashboard UI via RustEmbed at compile time.
+    # Build the Next.js static export so it can be placed at the expected path.
+    dashboard = stdenv.mkDerivation (finalAttrs': {
+      pname = "agent-browser-dashboard";
+      inherit (finalAttrs) version src;
+
+      nativeBuildInputs = [
+        nodejs
+        pnpm
+        pnpmConfigHook
+      ];
+
+      __darwinAllowLocalNetworking = true;
+
+      pnpmDeps = fetchPnpmDeps {
+        pname = "agent-browser-dashboard";
+        inherit (finalAttrs') version src;
+        inherit pnpm;
+        pnpmWorkspaces = [ "dashboard" ];
+        fetcherVersion = 4;
+        hash = "sha256-X9kDzM6/LqBMMHhR9KEw+M2xH3yUJu2y4o26WLjNdAE=";
+      };
+
+      pnpmWorkspaces = [ "dashboard" ];
+
+      # Replace Google Fonts fetch with a local font from nixpkgs since the
+      # Nix sandbox has no network access.
+      postPatch = ''
+        substituteInPlace packages/dashboard/src/app/layout.tsx --replace-fail \
+          '{ Geist } from "next/font/google"' \
+          'localFont from "next/font/local"'
+
+        substituteInPlace packages/dashboard/src/app/layout.tsx --replace-fail \
+          'Geist({ subsets: ["latin"], variable: "--font-sans" })' \
+          'localFont({ src: "./Geist-Regular.otf", variable: "--font-sans" })'
+
+        cp "${geist-font}/share/fonts/opentype/Geist-Regular.otf" \
+          packages/dashboard/src/app/Geist-Regular.otf
+      '';
+
+      buildPhase = ''
+        runHook preBuild
+        pnpm --filter dashboard build
+        runHook postBuild
+      '';
+
+      installPhase = ''
+        runHook preInstall
+        cp -r packages/dashboard/out $out
+        runHook postInstall
+      '';
+    });
     updateScript = nix-update-script {
       extraArgs = [
         "--subpackage"
