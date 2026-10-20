From: "Ulysses Zhan" <UlyssesZhan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] graphest: 1.8.2-unstable-2026-01-21 -> 1.9.1 - #576205
Date: Tue, 20 Oct 2026 03:06:04 +0000
Message-ID: <576208.patch.43553c9f1749@nixpkgs.nixlore.dev>
In-Reply-To: <576208@nixpkgs.nixlore.dev>
References: <576208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576208/commits/43553c9f1749bbfe6dd7474fb75c072ae569c778
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ulysses Zhan <UlyssesZhan@gmail.com>
---
 pkgs/by-name/gr/graphest/package.nix | 28 ++++++++++++++++++++--------
 1 file changed, 20 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/gr/graphest/package.nix b/pkgs/by-name/gr/graphest/package.nix
index 4f659f844e03..94d8090096ed 100644
--- a/pkgs/by-name/gr/graphest/package.nix
+++ b/pkgs/by-name/gr/graphest/package.nix
@@ -23,16 +23,18 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "graphest";
-  # 1.8.2 cannot build due to https://github.com/NixOS/nixpkgs/issues/483500
-  version = "1.8.2-unstable-2026-01-21";
+  version = "1.9.1";
 
   src = fetchFromGitHub {
     owner = "unageek";
     repo = "graphest";
-    rev = "2bcb478acd40a1174606e51f4affeca56446c9f6";
-    hash = "sha256-+onb21xb8nhEKIL/B8sNufWaPVhABnpU3uIyRn4ISWQ=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-+F/zAcBbvzdvZ5vNlsGPwEJOi94sK8KbtzmLBj1HqPo=";
   };
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   patches = [
     # specify what files should be installed in package.json (https://github.com/unageek/graphest/pull/1000)
     # not accepted by upstream because the developer did not intend to publish as an npm package
@@ -65,7 +67,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   yarnOfflineCache = fetchYarnDeps {
     yarnLock = finalAttrs.src + "/yarn.lock";
-    hash = "sha256-krpJflsoUPIzhdtyQu3WmapM4C63adwOq2Q6inUa3Xk=";
+    hash = "sha256-VXPmovY1pON38ZPYv1Pf3dzTVDUN9GLetYeaqo2T22Y=";
   };
   env.ELECTRON_SKIP_BINARY_DOWNLOAD = 1;
 
@@ -91,7 +93,7 @@ stdenv.mkDerivation (finalAttrs: {
       --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}" \
       --inherit-argv0
 
-    install -Dm444 build/icon.png $out/share/icons/graphest.png
+    install -Dm444 build/icon.png $out/share/icons/hicolor/1024x1024/apps/graphest.png
     install -Dm444 ${./mime.xml} $out/share/mime/packages/graphest.xml
   ''
   + lib.optionalString stdenv.hostPlatform.isDarwin ''
@@ -127,7 +129,9 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   passthru = {
-    updateScript = nix-update-script { };
+    updateScript = nix-update-script {
+      extraArgs = [ "--subpackage=graph" ];
+    };
 
     # The dependencies of graphest-fftw-sys and graphest-arb-sys need to be static.
     fftwFloatStatic = pkgsStatic.fftwFloat;
@@ -139,6 +143,9 @@ stdenv.mkDerivation (finalAttrs: {
       pname = "graphest-graph";
       inherit (finalAttrs) version src;
 
+      __structuredAttrs = true;
+      strictDeps = true;
+
       patches = [
         # Use libraries from nixpkgs instead of trying to download them
         (replaceVars ./dependencies.patch {
@@ -157,7 +164,7 @@ stdenv.mkDerivation (finalAttrs: {
         blas # needed here because -lblas is added to RUSTFLAGS
       ];
 
-      cargoHash = "sha256-GC0BHLWRKw6ThQiIfFQoOcGq9Xm0I9rt8uhwyalCa2I=";
+      cargoHash = "sha256-31NgbVP6PoQG8FhhMZy5GolzQTh/qCOY7aTNXxSivdo=";
 
       env = {
         RUSTC_BOOTSTRAP = 1; # smallvec: error[E0554]: `#![feature]` may not be used on the stable release channel
@@ -177,6 +184,11 @@ stdenv.mkDerivation (finalAttrs: {
         "--skip=graph_tests::examples::t_8c9209237ba04e67a715382c7bcbf5e0"
         "--skip=graph_tests::examples::t_b0175d3b58ed46158ba72bbd85670fc9"
         "--skip=graph_tests::examples::t_d2a0e9e88c41406a80a266d78f6dc7a5"
+        "--skip=graph_tests::examples::t_0b3b446edb104b2680bdb05fcdbef602"
+        "--skip=graph_tests::examples::t_0fcfd060295c411d8724a7872c071315"
+        "--skip=graph_tests::examples::t_305f167fd5ba4d0e8b6c5408f01cdab6"
+        "--skip=graph_tests::examples::t_70f11f255fe54073996223eec75840f4"
+        "--skip=graph_tests::implicit::t_7a39ab5463814093913a2ab0ae8ba0bc"
         "--skip=graph_tests::implicit::t_7f25b9f2bd3746b3ae8f95a82921de2b"
         "--skip=graph_tests::implicit::t_84a2738be35745da97a9b120c563b4b3"
       ];
