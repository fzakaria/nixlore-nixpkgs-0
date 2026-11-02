From: "Sebastian Kowalak" <contact+nix@skowalak.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 032/100] element-web-unwrapped: 1.12.30 -> 1.12.33
Date: Mon, 02 Nov 2026 13:11:44 +0000
Message-ID: <582228.patch.cf6000d94897@nixpkgs.nixlore.dev>
In-Reply-To: <582228@nixpkgs.nixlore.dev>
References: <582228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582228/commits/cf6000d9489701d93090915804fe4bd786b6aab9
X-GitHub-Login: airone01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Element Web now directly depends on @element-hq/element-call-component
from Git. Build the call component separately using the existing
standalone Element Call (element-call) package, but overriding / pinning
both Element Call and its Matrix SDK.

Changelog: https://github.com/element-hq/element-web/releases/tag/v1.12.33
Changelog: https://github.com/element-hq/element-web/releases/tag/v1.12.32
Changelog: https://github.com/element-hq/element-web/releases/tag/v1.12.31
Diff: https://github.com/element-hq/element-web/compare/v1.12.30...v1.12.33
(cherry picked from commit 0b29528d652a692d7042882bd395f14a7be0a0b7)
---
 .../el/element-web-unwrapped/package.nix      | 68 ++++++++++++++++++-
 1 file changed, 65 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/el/element-web-unwrapped/package.nix b/pkgs/by-name/el/element-web-unwrapped/package.nix
index 39302811031e..601628ed64f3 100644
--- a/pkgs/by-name/el/element-web-unwrapped/package.nix
+++ b/pkgs/by-name/el/element-web-unwrapped/package.nix
@@ -5,6 +5,7 @@
   jq,
   nodejs,
   jitsi-meet,
+  element-call,
   fetchPnpmDeps,
   pnpm_11,
   pnpmConfigHook,
@@ -13,6 +14,63 @@
 
 let
   pnpm = pnpm_11;
+  element-call-component = element-call.overrideAttrs (
+    finalAttrs: previousAttrs: {
+      pname = "element-call-component";
+      version = "0-unstable-2026-10-11";
+
+      src = fetchFromGitHub {
+        owner = "element-hq";
+        repo = "element-call";
+        rev = "6438c18b73773904557baa0b359f3ebed1be76e2";
+        hash = "sha256-A2+siwOyGjqoC/9anm5X3CsRe8iGMU+koYuASCbgjoE=";
+      };
+
+      pnpmDeps = fetchPnpmDeps {
+        inherit (finalAttrs) pname version src;
+        inherit pnpm;
+        fetcherVersion = 4;
+        hash = "sha256-azoAg2QMTyDVPK7tN5M8o9rycAnpQNcozDjInX6gQv8=";
+      };
+
+      matrix-js-sdk = element-call.matrix-js-sdk.overrideAttrs (sdkAttrs: {
+        version = "43.0.0-unstable-2026-10-01";
+
+        src = fetchFromGitHub {
+          owner = "matrix-org";
+          repo = "matrix-js-sdk";
+          rev = "fa4772a4ddd335a5a8bfbf8bb21df49b70f7a999";
+          hash = "sha256-ldquetRKrjgI+YN2zp6mXzqEqSpBFqKCwJw8UEoD+gY=";
+        };
+
+        pnpmDeps = fetchPnpmDeps {
+          inherit (sdkAttrs) pname version src;
+          inherit pnpm;
+          fetcherVersion = 4;
+          hash = "sha256-TPr/z7D9FkvToUE1gQEZwXMMllx5U224s8+O9yNT2BM=";
+        };
+      });
+
+      buildPhase = ''
+        runHook preBuild
+        cp -r ${finalAttrs.matrix-js-sdk}/* node_modules/matrix-js-sdk/
+        pnpm build:component
+        runHook postBuild
+      '';
+
+      installPhase = ''
+        runHook preInstall
+        cp -r component $out
+        runHook postInstall
+      '';
+
+      passthru.tests = { };
+      meta = previousAttrs.meta // {
+        changelog = "https://github.com/element-hq/element-call/commits/${finalAttrs.src.rev}";
+        description = "Element Call React component";
+      };
+    }
+  );
   noPhoningHome = {
     disable_guests = true; # disable automatic guest account registration at matrix.org
   };
@@ -25,13 +83,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "element-web";
-  version = "1.12.30";
+  version = "1.12.33";
 
   src = fetchFromGitHub {
     owner = "element-hq";
     repo = "element-web";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-4MdfIEfpWtYHmBGMX7d1S/PgUpHLTLIkVT28/LpeSm0=";
+    hash = "sha256-eNa91kkOPH4su4xp5Nejrd6Y1gnrNjHhjfoLRckpxAY=";
   };
 
   pnpmDeps = fetchPnpmDeps {
@@ -39,7 +97,7 @@ stdenv.mkDerivation (finalAttrs: {
     inherit (finalAttrs) version src;
     inherit pnpm;
     fetcherVersion = 4;
-    hash = "sha256-6Kyv9Hp6p04JVmDfAyMkb0AAbRqswthNvku0S42QzDA=";
+    hash = "sha256-x/fZlTMVrsYUzZJWZ6RTeDhrKh0Si+mnTbx0eESP/qM=";
   };
 
   nativeBuildInputs = [
@@ -55,6 +113,8 @@ stdenv.mkDerivation (finalAttrs: {
   buildPhase = ''
     runHook preBuild
 
+    cp -r ${element-call-component}/dist apps/web/node_modules/@element-hq/element-call-component/
+
     cd apps/web
 
     export VERSION=${finalAttrs.version}
@@ -74,6 +134,8 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
+  passthru = { inherit element-call-component; };
+
   meta = {
     description = "Glossy Matrix collaboration client for the web";
     homepage = "https://element.io/";
