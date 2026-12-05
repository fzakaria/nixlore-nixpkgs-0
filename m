From: "PhiliPdB" <phlpdbrn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rapidraw: Use prebuilt onnxruntime webgpu library
Date: Sat, 05 Dec 2026 15:13:41 +0000
Message-ID: <597968.patch.a55c02ec5210@nixpkgs.nixlore.dev>
In-Reply-To: <597968@nixpkgs.nixlore.dev>
References: <597968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597968/commits/a55c02ec52106bfae1e4737ac4aa57655cb21b34
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To enable running AI models on a gpu on linux

(cherry picked from commit 9a10682cb53fda6e704caa52eac4705d914cfc10)
---
 pkgs/by-name/ra/rapidraw/package.nix | 24 +++++++++++++++++++++++-
 1 file changed, 23 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ra/rapidraw/package.nix b/pkgs/by-name/ra/rapidraw/package.nix
index a394fd2e8c1e..44bc452cda76 100644
--- a/pkgs/by-name/ra/rapidraw/package.nix
+++ b/pkgs/by-name/ra/rapidraw/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromGitHub,
   fetchNpmDeps,
+  fetchurl,
   rustPlatform,
   makeWrapper,
   pkg-config,
@@ -45,6 +46,19 @@
   nix-update-script,
 }:
 
+let
+  arch = stdenv.hostPlatform.parsed.cpu.name;
+  # Use upstreams pre-build webgpu plugin, since it is not packaged in nixpkgs yet (requires packaging Dawn first)
+  webgpuPlugin = fetchurl {
+    url = "https://huggingface.co/CyberTimon/RapidRAW-Models/resolve/fd3a8ffa6e67a693832eb728dfa5e4f5f27af3e8/onnxruntimes-v1.24.4/libonnxruntime-providers-webgpu-linux-${arch}.so";
+    hash =
+      {
+        x86_64 = "sha256-W3Ebnc7OzC0I/7M9OEffTH0kgEwtH/k6om0tEYkcmRY=";
+        aarch64 = "sha256-+IMJTmgvOFF3zB/1NgBRZtGN6oZH2us9SuDQMPD85lk=";
+      }
+      .${arch};
+  };
+in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "rapidraw";
   version = "1.7.2";
@@ -149,8 +163,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
       # Ensure the resources directory exists before linking
       mkdir -p $out/lib/RapidRAW/resources
 
-      # link the .so file
+      # Link onnxruntime shared library
       ln -sf ${onnxruntime}/lib/libonnxruntime.so $out/lib/RapidRAW/resources/libonnxruntime.so
+      # Install vendored webgpu plugin
+      install -Dm755 ${webgpuPlugin} $out/lib/RapidRAW/resources/libonnxruntime_providers_webgpu.so
+      patchelf --set-rpath ${lib.makeLibraryPath [ stdenv.cc.cc.lib ]} \
+        $out/lib/RapidRAW/resources/libonnxruntime_providers_webgpu.so
     ''
     + lib.optionalString stdenv.hostPlatform.isDarwin ''
       # The app also dlopen()s libonnxruntime.dylib at a hardcoded path inside the bundle
@@ -177,6 +195,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     description = "Blazingly-fast, non-destructive, and GPU-accelerated RAW image editor built with performance in mind";
     homepage = "https://github.com/CyberTimon/RapidRAW";
     license = lib.licenses.agpl3Only;
+    sourceProvenance = with lib.sourceTypes; [
+      fromSource
+      binaryNativeCode # WebGPU plugin for linux
+    ];
     mainProgram = "rapidraw";
     maintainers = with lib.maintainers; [
       philipdb
