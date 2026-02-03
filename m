From: "janhencic" <jan@hencic.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fish-lsp: 1.0.10 -> 1.1.3
Date: Tue, 03 Feb 2026 19:16:28 +0000
Message-ID: <486650.patch.3455c6e778b0@nixpkgs.nixlore.dev>
In-Reply-To: <486650@nixpkgs.nixlore.dev>
References: <486650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486650/commits/3455c6e778b021509fc59470f8c50d7e0e799ba8
X-GitHub-Login: janhencic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/fish-lsp/package.nix | 47 ++++++++++++++--------------
 1 file changed, 24 insertions(+), 23 deletions(-)

diff --git a/pkgs/by-name/fi/fish-lsp/package.nix b/pkgs/by-name/fi/fish-lsp/package.nix
index eeafb87393e4..28a72e4b8a3b 100644
--- a/pkgs/by-name/fi/fish-lsp/package.nix
+++ b/pkgs/by-name/fi/fish-lsp/package.nix
@@ -12,21 +12,22 @@
   which,
   yarnBuildHook,
   yarnConfigHook,
+  testers,
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "fish-lsp";
-  version = "1.0.10";
+  version = "1.1.3";
 
   src = fetchFromGitHub {
     owner = "ndonfris";
     repo = "fish-lsp";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-OZiqEef4jE1H47mweVCzhaRCSsFdpgUdCSuhWRz2n2M=";
+    hash = "sha256-G0RaDXn3UNkdrlnjNH75ftvcLgAuiY09aXY3MXjaLEE=";
   };
 
   yarnOfflineCache = fetchYarnDeps {
     yarnLock = finalAttrs.src + "/yarn.lock";
-    hash = "sha256-N9P2mmqAfbg/Kpqx+vZbb+fhaD1I/3UjiJaEqFPJyO0=";
+    hash = "sha256-uLrdja3G/OwHZXkQbKXsPmGRIs08b3sCPtxtP1a52fg=";
   };
 
   nativeBuildInputs = [
@@ -39,16 +40,7 @@ stdenv.mkDerivation (finalAttrs: {
     fish
   ];
 
-  yarnBuildScript = "setup";
-
-  postBuild = ''
-    yarn --offline compile
-  '';
-
-  # We do it in postPatch, since it needs to be fixed before buildPhase
-  postPatch = ''
-    patchShebangs bin/fish-lsp
-  '';
+  yarnBuildScript = "build:npm";
 
   installPhase = ''
     runHook preInstall
@@ -61,7 +53,7 @@ stdenv.mkDerivation (finalAttrs: {
     cp -r . $out/share/fish-lsp
 
     makeWrapper ${lib.getExe nodejs} "$out/bin/fish-lsp" \
-      --add-flags "$out/share/fish-lsp/out/cli.js" \
+      --add-flags "$out/share/fish-lsp/dist/fish-lsp" \
       --prefix PATH : "${
         lib.makeBinPath [
           fish
@@ -79,15 +71,24 @@ stdenv.mkDerivation (finalAttrs: {
 
   doDist = false;
 
-  # fish-lsp adds tags for all its pre-release versions, which leads to
-  # incorrect r-ryantm bumps. This regex allows a dash at the end followed by a
-  # number (like `v1.0.9-1`). but it prevents matches with a dash followed by
-  # text (like `v1.0.11-pre.10`). or, of course, no dash at all
-  passthru.updateScript = nix-update-script {
-    extraArgs = [
-      "--version-regex"
-      "v(\\d+\\.\\d+\\.\\d+(?:-\\d+)?)$"
-    ];
+  passthru = {
+    # fish-lsp adds tags for all its pre-release versions, which leads to
+    # incorrect r-ryantm bumps. This regex allows a dash at the end followed by a
+    # number (like `v1.0.9-1`). but it prevents matches with a dash followed by
+    # text (like `v1.0.11-pre.10`). or, of course, no dash at all
+    updateScript = nix-update-script {
+      extraArgs = [
+        "--version-regex"
+        "v(\\d+\\.\\d+\\.\\d+(?:-\\d+)?)$"
+      ];
+    };
+
+    tests = {
+      version = testers.testVersion {
+        package = finalAttrs.finalPackage;
+        version = finalAttrs.version;
+      };
+    };
   };
 
   meta = {
