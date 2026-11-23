From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] element-desktop: 1.12.33 -> 1.12.36
Date: Mon, 23 Nov 2026 15:40:14 +0000
Message-ID: <592161.patch.d57c3f28a5c4@nixpkgs.nixlore.dev>
In-Reply-To: <592161@nixpkgs.nixlore.dev>
References: <592161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592161/commits/d57c3f28a5c4b1cb865206e9305221815424b2d2
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/element-hq/element-web/releases/tag/v1.12.36
Diff: https://github.com/element-hq/element-web/compare/v1.12.33...v1.12.36
---
 pkgs/by-name/el/element-desktop/package.nix   |  6 +-
 .../el/element-web-unwrapped/package.nix      | 68 +------------------
 2 files changed, 6 insertions(+), 68 deletions(-)

diff --git a/pkgs/by-name/el/element-desktop/package.nix b/pkgs/by-name/el/element-desktop/package.nix
index 36b62357ea70..b1d8d6e628a6 100644
--- a/pkgs/by-name/el/element-desktop/package.nix
+++ b/pkgs/by-name/el/element-desktop/package.nix
@@ -32,13 +32,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "element-desktop";
-  version = "1.12.33";
+  version = "1.12.36";
 
   src = fetchFromGitHub {
     owner = "element-hq";
     repo = "element-web";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-eNa91kkOPH4su4xp5Nejrd6Y1gnrNjHhjfoLRckpxAY=";
+    hash = "sha256-SnZjhi7gXH+e8uI2DIKjLw7qwJN3vVailJSMU3hqxck=";
   };
 
   pnpmDeps = fetchPnpmDeps {
@@ -49,7 +49,7 @@ stdenv.mkDerivation (finalAttrs: {
       ;
     inherit pnpm;
     fetcherVersion = 4;
-    hash = "sha256-x/fZlTMVrsYUzZJWZ6RTeDhrKh0Si+mnTbx0eESP/qM=";
+    hash = "sha256-+vDpUucpvUcg8GeCwSccEQFIX1TVfwXBU/L/O+6Y5wA=";
   };
 
   env.ELECTRON_SKIP_BINARY_DOWNLOAD = "1";
diff --git a/pkgs/by-name/el/element-web-unwrapped/package.nix b/pkgs/by-name/el/element-web-unwrapped/package.nix
index b4f402715efb..59ca9219c714 100644
--- a/pkgs/by-name/el/element-web-unwrapped/package.nix
+++ b/pkgs/by-name/el/element-web-unwrapped/package.nix
@@ -5,7 +5,6 @@
   jq,
   nodejs,
   jitsi-meet,
-  element-call,
   fetchPnpmDeps,
   pnpm_11,
   pnpmConfigHook,
@@ -14,63 +13,6 @@
 
 let
   pnpm = pnpm_11;
-  element-call-component = element-call.overrideAttrs (
-    finalAttrs: previousAttrs: {
-      pname = "element-call-component";
-      version = "0-unstable-2026-10-11";
-
-      src = fetchFromGitHub {
-        owner = "element-hq";
-        repo = "element-call";
-        rev = "6438c18b73773904557baa0b359f3ebed1be76e2";
-        hash = "sha256-A2+siwOyGjqoC/9anm5X3CsRe8iGMU+koYuASCbgjoE=";
-      };
-
-      pnpmDeps = fetchPnpmDeps {
-        inherit (finalAttrs) pname version src;
-        inherit pnpm;
-        fetcherVersion = 4;
-        hash = "sha256-azoAg2QMTyDVPK7tN5M8o9rycAnpQNcozDjInX6gQv8=";
-      };
-
-      matrix-js-sdk = element-call.matrix-js-sdk.overrideAttrs (sdkAttrs: {
-        version = "43.0.0-unstable-2026-10-01";
-
-        src = fetchFromGitHub {
-          owner = "matrix-org";
-          repo = "matrix-js-sdk";
-          rev = "fa4772a4ddd335a5a8bfbf8bb21df49b70f7a999";
-          hash = "sha256-ldquetRKrjgI+YN2zp6mXzqEqSpBFqKCwJw8UEoD+gY=";
-        };
-
-        pnpmDeps = fetchPnpmDeps {
-          inherit (sdkAttrs) pname version src;
-          inherit pnpm;
-          fetcherVersion = 4;
-          hash = "sha256-TPr/z7D9FkvToUE1gQEZwXMMllx5U224s8+O9yNT2BM=";
-        };
-      });
-
-      buildPhase = ''
-        runHook preBuild
-        cp -r ${finalAttrs.matrix-js-sdk}/* node_modules/matrix-js-sdk/
-        pnpm build:component
-        runHook postBuild
-      '';
-
-      installPhase = ''
-        runHook preInstall
-        cp -r component $out
-        runHook postInstall
-      '';
-
-      passthru.tests = { };
-      meta = previousAttrs.meta // {
-        changelog = "https://github.com/element-hq/element-call/commits/${finalAttrs.src.rev}";
-        description = "Element Call React component";
-      };
-    }
-  );
   noPhoningHome = {
     disable_guests = true; # disable automatic guest account registration at matrix.org
   };
@@ -83,13 +25,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "element-web";
-  version = "1.12.33";
+  version = "1.12.36";
 
   src = fetchFromGitHub {
     owner = "element-hq";
     repo = "element-web";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-eNa91kkOPH4su4xp5Nejrd6Y1gnrNjHhjfoLRckpxAY=";
+    hash = "sha256-SnZjhi7gXH+e8uI2DIKjLw7qwJN3vVailJSMU3hqxck=";
   };
 
   pnpmDeps = fetchPnpmDeps {
@@ -97,7 +39,7 @@ stdenv.mkDerivation (finalAttrs: {
     inherit (finalAttrs) version src;
     inherit pnpm;
     fetcherVersion = 4;
-    hash = "sha256-x/fZlTMVrsYUzZJWZ6RTeDhrKh0Si+mnTbx0eESP/qM=";
+    hash = "sha256-+vDpUucpvUcg8GeCwSccEQFIX1TVfwXBU/L/O+6Y5wA=";
   };
 
   nativeBuildInputs = [
@@ -113,8 +55,6 @@ stdenv.mkDerivation (finalAttrs: {
   buildPhase = ''
     runHook preBuild
 
-    cp -r ${element-call-component}/dist apps/web/node_modules/@element-hq/element-call-component/
-
     cd apps/web
 
     export VERSION=${finalAttrs.version}
@@ -134,8 +74,6 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
-  passthru = { inherit element-call-component; };
-
   meta = {
     description = "Matrix client for the web";
     homepage = "https://element.io/";
