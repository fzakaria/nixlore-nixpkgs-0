From: "Anders Kaseorg" <andersk@mit.edu>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_zulip:_5.12.2_=E2=86=92_5.12.3?=
Date: Thu, 01 Jan 2026 18:23:20 +0000
Message-ID: <475981.patch.b8a3790d5e5d@nixpkgs.nixlore.dev>
In-Reply-To: <475981@nixpkgs.nixlore.dev>
References: <475981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475981/commits/b8a3790d5e5dbc94e0a390122265c1884534fba8
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anders Kaseorg <andersk@mit.edu>
(cherry picked from commit 4f26f038b553655d3cfba7a2a94295e214b84594)
---
 pkgs/by-name/zu/zulip/package.nix | 48 +++++++++++++++++--------------
 1 file changed, 27 insertions(+), 21 deletions(-)

diff --git a/pkgs/by-name/zu/zulip/package.nix b/pkgs/by-name/zu/zulip/package.nix
index f5922fd35483..b52ae9fb3910 100644
--- a/pkgs/by-name/zu/zulip/package.nix
+++ b/pkgs/by-name/zu/zulip/package.nix
@@ -1,45 +1,52 @@
 {
+  stdenv,
   lib,
   fetchFromGitHub,
-  buildNpmPackage,
+  fetchPnpmDeps,
+  nodejs,
+  pnpm_10,
+  pnpmConfigHook,
   python3,
-  electron_37,
+  electron_39,
   makeDesktopItem,
-  makeShellWrapper,
+  makeBinaryWrapper,
   copyDesktopItems,
 }:
 
-buildNpmPackage rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "zulip";
-  version = "5.12.2";
+  version = "5.12.3";
 
   src = fetchFromGitHub {
     owner = "zulip";
     repo = "zulip-desktop";
-    tag = "v${version}";
-    hash = "sha256-+OS3Fw4Z1ZOzXou1sK39AUFLI78nUl4UBVYA3SNH7I0=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-jRco2eyQrWf5jGvdWYn4mt8FD/xu1+FftQoB3wuF2Lw=";
   };
 
-  npmDepsHash = "sha256-5qjBZfl9kse97y5Mru4RF4RLTbojoXeUp84I/bOHEcw=";
-  makeCacheWritable = true;
-
-  env = {
-    ELECTRON_SKIP_BINARY_DOWNLOAD = 1;
+  pnpmDeps = fetchPnpmDeps {
+    inherit (finalAttrs) pname version src;
+    pnpm = pnpm_10;
+    fetcherVersion = 3;
+    hash = "sha256-s/KllzT46L2o4SWS3z3Z7FDQD6FEEEAnPdM6tsfGRUo=";
   };
 
   nativeBuildInputs = [
-    makeShellWrapper
+    nodejs
+    pnpm_10
+    pnpmConfigHook
+    makeBinaryWrapper
     copyDesktopItems
-    (python3.withPackages (ps: with ps; [ distutils ]))
+    python3
   ];
 
-  dontNpmBuild = true;
   buildPhase = ''
     runHook preBuild
 
-    npm run pack -- \
-      -c.electronDist=${electron_37}/libexec/electron \
-      -c.electronVersion=${electron_37.version}
+    npm_config_nodedir=${electron_39.headers} \
+      node --run pack -- \
+      -c.electronDist=${electron_39}/libexec/electron \
+      -c.electronVersion=${electron_39.version}
 
     runHook postBuild
   '';
@@ -52,9 +59,8 @@ buildNpmPackage rec {
 
     install -m 444 -D app/resources/zulip.png $out/share/icons/hicolor/512x512/apps/zulip.png
 
-    makeShellWrapper '${lib.getExe electron_37}' "$out/bin/zulip" \
+    makeBinaryWrapper '${lib.getExe electron_39}' "$out/bin/zulip" \
       --add-flags "$out/share/lib/zulip/app.asar" \
-      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-wayland-ime=true}}" \
       --inherit-argv0
 
     runHook postInstall
@@ -85,4 +91,4 @@ buildNpmPackage rec {
     platforms = lib.platforms.linux;
     mainProgram = "zulip";
   };
-}
+})
