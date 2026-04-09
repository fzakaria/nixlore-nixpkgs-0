From: "codgician" <15964984+codgician@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] agent-browser: 0.23.3 -> 0.25.4
Date: Thu, 09 Apr 2026 14:45:54 +0000
Message-ID: <508341.patch.9fd47a593555@nixpkgs.nixlore.dev>
In-Reply-To: <508341@nixpkgs.nixlore.dev>
References: <508341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508341/commits/9fd47a593555b432d0028ba32c49536d13b10c45
X-GitHub-Login: codgician
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ag/agent-browser/package.nix | 89 +++++++++++++++++++++--
 1 file changed, 82 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/ag/agent-browser/package.nix b/pkgs/by-name/ag/agent-browser/package.nix
index ca85222631a4..3a47929d3143 100644
--- a/pkgs/by-name/ag/agent-browser/package.nix
+++ b/pkgs/by-name/ag/agent-browser/package.nix
@@ -1,25 +1,92 @@
 {
   lib,
+  stdenv,
   fetchFromGitHub,
+  fetchPnpmDeps,
   rustPlatform,
+  nodejs,
+  pnpm,
+  pnpmConfigHook,
+  geist-font,
   nix-update-script,
   writableTmpDirAsHomeHook,
 }:
 
-rustPlatform.buildRustPackage (finalAttrs: {
-  pname = "agent-browser";
-  version = "0.23.3";
+let
+  version = "0.25.4";
 
   src = fetchFromGitHub {
     owner = "vercel-labs";
     repo = "agent-browser";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-Q02sJr14zRrVrRJ0M30AD0EG7DGkYtafCH6/kI15/xk=";
+    tag = "v${version}";
+    hash = "sha256-2Dv+ZY9cvcz6EIpI+gkV9w5eqQzpAD2N+yf4dJrmdwg=";
+  };
+
+  # The Rust CLI embeds the dashboard UI via RustEmbed at compile time.
+  # Build the Next.js static export so it can be placed at the expected path.
+  dashboard = stdenv.mkDerivation {
+    pname = "agent-browser-dashboard";
+    inherit version src;
+
+    nativeBuildInputs = [
+      nodejs
+      pnpm
+      pnpmConfigHook
+    ];
+
+    __darwinAllowLocalNetworking = true;
+
+    pnpmDeps = fetchPnpmDeps {
+      pname = "agent-browser-dashboard";
+      inherit version src;
+      pnpmWorkspaces = [ "dashboard" ];
+      fetcherVersion = 3;
+      hash = "sha256-ldxmXpejqVN/xuWcdLYMwNPc1VZ1rdNwRrumy8Is3N4=";
+    };
+
+    pnpmWorkspaces = [ "dashboard" ];
+
+    # Replace Google Fonts fetch with a local font from nixpkgs since
+    # the nix sandbox has no network access.
+    postPatch = ''
+      substituteInPlace packages/dashboard/src/app/layout.tsx --replace-fail \
+        '{ Geist } from "next/font/google"' \
+        'localFont from "next/font/local"'
+
+      substituteInPlace packages/dashboard/src/app/layout.tsx --replace-fail \
+        'Geist({ subsets: ["latin"], variable: "--font-sans" })' \
+        'localFont({ src: "./Geist-Regular.otf", variable: "--font-sans" })'
+
+      cp "${geist-font}/share/fonts/opentype/Geist-Regular.otf" \
+        packages/dashboard/src/app/Geist-Regular.otf
+    '';
+
+    buildPhase = ''
+      runHook preBuild
+      pnpm --filter dashboard build
+      runHook postBuild
+    '';
+
+    installPhase = ''
+      runHook preInstall
+      cp -r packages/dashboard/out $out
+      runHook postInstall
+    '';
   };
+in
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "agent-browser";
+  inherit version src;
 
   sourceRoot = "${finalAttrs.src.name}/cli";
 
-  cargoHash = "sha256-smJ+ODr88moz+16G9fXSz/NNiGngWeoTuQtBn21qu1s=";
+  cargoHash = "sha256-3vzVVHFo13ZLsbbXw7n9BE/YXBJwoxzhvfjuqOQwdfg=";
+
+  # Place the pre-built dashboard where RustEmbed expects it
+  postUnpack = ''
+    chmod u+w source/packages/dashboard
+    cp -r ${dashboard} source/packages/dashboard/out
+  '';
 
   nativeCheckInputs = [ writableTmpDirAsHomeHook ];
 
@@ -31,7 +98,15 @@ rustPlatform.buildRustPackage (finalAttrs: {
     cp -r ../skills $out/share/agent-browser/
   '';
 
-  passthru.updateScript = nix-update-script { };
+  passthru = {
+    inherit dashboard;
+    updateScript = nix-update-script {
+      extraArgs = [
+        "--subpackage"
+        "dashboard"
+      ];
+    };
+  };
 
   meta = {
     description = "Headless browser automation CLI for AI agents";
