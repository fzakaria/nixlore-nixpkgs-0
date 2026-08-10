From: "Angel J" <78835633+Iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] oxlint: upgrade to pnpm 11, fetcherVersion 4, and pnpmBuildHook
Date: Mon, 10 Aug 2026 20:24:34 +0000
Message-ID: <551257.patch.011bfc69ef61@nixpkgs.nixlore.dev>
In-Reply-To: <551257@nixpkgs.nixlore.dev>
References: <551257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551257/commits/011bfc69ef612edeee326610bb3e2b088f1a13eb
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ox/oxlint/package.nix | 25 ++++++++++++-------------
 1 file changed, 12 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/ox/oxlint/package.nix b/pkgs/by-name/ox/oxlint/package.nix
index 069ccd958d37..dc07db09933e 100644
--- a/pkgs/by-name/ox/oxlint/package.nix
+++ b/pkgs/by-name/ox/oxlint/package.nix
@@ -3,8 +3,9 @@
   stdenv,
   fetchFromGitHub,
   fetchPnpmDeps,
+  pnpm_11,
   pnpmConfigHook,
-  pnpm_10,
+  pnpmBuildHook,
   nodejs_24,
   nodejs-slim,
   rustPlatform,
@@ -19,6 +20,9 @@
   darwin,
 }:
 
+let
+  pnpm = pnpm_11;
+in
 # Build with pnpm instead of buildRustPackage because the upstream npm CLI is the
 # JS-plugin-capable runtime. The standalone Rust `oxlint` binary intentionally
 # runs without an external linter, which leaves `jsPlugins` configs inert.
@@ -40,20 +44,23 @@ stdenv.mkDerivation (finalAttrs: {
 
   pnpmDeps = fetchPnpmDeps {
     inherit (finalAttrs) pname version src;
-    pnpm = pnpm_10;
-    fetcherVersion = 3;
-    hash = "sha256-CjhQyPY9Bsj8g+tVVqfd5i/wKDSeU+geEssEzDsSi1A=";
+    inherit pnpm;
+    fetcherVersion = 4;
+    hash = "sha256-fdXk7ODkw9zQSsxGG85We5VKAG8j/NRAcDRWz5zli80=";
   };
 
   dontUseCmakeConfigure = true;
 
+  pnpmWorkspaces = [ "oxlint-app" ];
+
   nativeBuildInputs = [
     cargo
     cmake
     makeBinaryWrapper
     nodejs_24
     pnpmConfigHook
-    pnpm_10
+    pnpmBuildHook
+    pnpm
     rustPlatform.cargoSetupHook
     rustc
   ];
@@ -75,14 +82,6 @@ stdenv.mkDerivation (finalAttrs: {
     done
   '';
 
-  buildPhase = ''
-    runHook preBuild
-
-    pnpm --workspace-concurrency=1 --filter oxlint-app run build
-
-    runHook postBuild
-  '';
-
   installPhase = ''
     runHook preInstall
 
