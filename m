From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] grayjay: build frontend in the main derivation
Date: Fri, 07 Aug 2026 17:58:21 +0000
Message-ID: <550255.patch.0611220d257d@nixpkgs.nixlore.dev>
In-Reply-To: <550255@nixpkgs.nixlore.dev>
References: <550255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550255/commits/0611220d257d5c9c599b6c381b4308f6a4f55b0b
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/grayjay-frontend/package.nix | 35 --------------------
 pkgs/by-name/gr/grayjay/package.nix          | 23 +++++++++----
 2 files changed, 17 insertions(+), 41 deletions(-)
 delete mode 100644 pkgs/by-name/gr/grayjay-frontend/package.nix

diff --git a/pkgs/by-name/gr/grayjay-frontend/package.nix b/pkgs/by-name/gr/grayjay-frontend/package.nix
deleted file mode 100644
index c04dc044b631..000000000000
--- a/pkgs/by-name/gr/grayjay-frontend/package.nix
+++ /dev/null
@@ -1,35 +0,0 @@
-{
-  lib,
-  buildNpmPackage,
-  grayjay,
-}:
-
-buildNpmPackage {
-  pname = "${grayjay.pname}-frontend";
-
-  # nixpkgs-update: no auto update
-  inherit (grayjay) version src;
-
-  sourceRoot = "source/Grayjay.Desktop.Web";
-
-  __structuredAttrs = true;
-  strictDeps = true;
-  npmBuildScript = "build";
-  npmDepsHash = "sha256-3yJIPkuEvkFL9Wb4y/r0yEULQbXx/wHqicFBLzOPj68=";
-
-  installPhase = ''
-    runHook preInstall
-    cp -r dist/ $out
-    runHook postInstall
-  '';
-
-  meta = {
-    description = "Grayjay frontend subpackage";
-    inherit (grayjay.meta)
-      homepage
-      license
-      maintainers
-      platforms
-      ;
-  };
-}
diff --git a/pkgs/by-name/gr/grayjay/package.nix b/pkgs/by-name/gr/grayjay/package.nix
index e7b2a8be22d4..e27a94aac7c6 100644
--- a/pkgs/by-name/gr/grayjay/package.nix
+++ b/pkgs/by-name/gr/grayjay/package.nix
@@ -1,6 +1,9 @@
 {
   buildDotnetModule,
   fetchFromGitLab,
+  fetchNpmDeps,
+  npmHooks,
+  nodejs,
   dotnetCorePackages,
   lib,
   ffmpeg,
@@ -42,7 +45,6 @@
   krb5,
   wrapGAppsHook3,
   _experimental-update-script-combinators,
-  grayjay-frontend,
   grayjay-libcurlshim,
 }:
 let
@@ -65,8 +67,6 @@ buildDotnetModule (finalAttrs: {
 
   inherit version src;
 
-  frontend = grayjay-frontend;
-
   __structuredAttrs = true;
   strictDeps = true;
   buildInputs = [
@@ -85,6 +85,8 @@ buildDotnetModule (finalAttrs: {
   ];
 
   nativeBuildInputs = [
+    npmHooks.npmConfigHook
+    nodejs
     autoPatchelfHook
     wrapGAppsHook3
     copyDesktopItems
@@ -131,9 +133,20 @@ buildDotnetModule (finalAttrs: {
 
   executables = [ "Grayjay" ];
 
+  npmRoot = "Grayjay.Desktop.Web";
+  npmDeps = fetchNpmDeps {
+    name = "grayjay-frontend-${finalAttrs.version}-npm-deps";
+    inherit (finalAttrs) src;
+    sourceRoot = "${finalAttrs.src.name}/${finalAttrs.npmRoot}";
+    hash = "sha256-3yJIPkuEvkFL9Wb4y/r0yEULQbXx/wHqicFBLzOPj68=";
+  };
+
   preBuild = ''
+    pushd "$npmRoot"
+    npm run build
+    popd
     rm -r Grayjay.ClientServer/wwwroot/web
-    cp -r ${grayjay-frontend} Grayjay.ClientServer/wwwroot/web
+    cp -r "$npmRoot/dist" Grayjay.ClientServer/wwwroot/web
   '';
 
   postInstall = ''
@@ -190,8 +203,6 @@ buildDotnetModule (finalAttrs: {
   passthru.updateScript = _experimental-update-script-combinators.sequence [
     (nix-update-script {
       extraArgs = [
-        "--subpackage"
-        "frontend"
         "--url"
         "https://gitlab.futo.org/api/v4/projects/videostreaming%2FGrayjay%2EDesktop/repository/archive.tar.gz?sha=refs%2Ftags%2F10"
       ];
