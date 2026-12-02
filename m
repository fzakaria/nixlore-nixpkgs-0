From: "taciturnaxolotl" <taciturnaxolotl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rapidraw: 1.7.1 -> 1.7.2
Date: Wed, 02 Dec 2026 02:49:37 +0000
Message-ID: <596207.c7333237225@nixpkgs.nixlore.dev>
In-Reply-To: <596207@nixpkgs.nixlore.dev>
References: <596207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596207#issuecomment-7333237225
X-GitHub-Login: taciturnaxolotl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did some digging on the onnxruntime lib and I got it working if we bundle the plugin but that would change the license. We can't build the plugin from source until Google's dawn is in nixpkgs which sounds like a much harder problem. Would you be able to test this on your machine?

```diff
diff --git a/pkgs/by-name/ra/rapidraw/package.nix b/pkgs/by-name/ra/rapidraw/package.nix
index 70563a6a4c62..6ce9284a8c20 100644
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
@@ -45,6 +46,24 @@
   nix-update-script,
 }:
 
+let
+  # upstream's prebuilt WebGPU plugin for onnxruntime; once google dawn is packaged in nixpkgs it could also be built from source
+  webgpuPlugin =
+    let
+      arch = stdenv.hostPlatform.parsed.cpu.name;
+    in
+    fetchurl {
+      url = "https://huggingface.co/CyberTimon/RapidRAW-Models/resolve/main/onnxruntimes-v1.24.4/libonnxruntime-providers-webgpu-linux-${arch}.so";
+      hash =
+        {
+          x86_64 = "sha256-W3Ebnc7OzC0I/7M9OEffTH0kgEwtH/k6om0tEYkcmRY=";
+          aarch64 = "sha256-+IMJTmgvOFF3zB/1NgBRZtGN6oZH2us9SuDQMPD85lk=";
+        }
+        .${arch};
+    };
+in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "rapidraw";
   version = "1.7.2";
@@ -151,6 +170,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
       # link the .so file
       ln -sf ${onnxruntime}/lib/libonnxruntime.so $out/lib/RapidRAW/resources/libonnxruntime.so
+
+      install -Dm755 ${webgpuPlugin} $out/lib/RapidRAW/resources/libonnxruntime_providers_webgpu.so
+      patchelf --set-rpath ${lib.makeLibraryPath [ stdenv.cc.cc.lib ]} \
+        $out/lib/RapidRAW/resources/libonnxruntime_providers_webgpu.so
     ''
     + lib.optionalString stdenv.hostPlatform.isDarwin ''
       # The app also dlopen()s libonnxruntime.dylib at a hardcoded path inside the bundle
@@ -177,6 +201,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     description = "Blazingly-fast, non-destructive, and GPU-accelerated RAW image editor built with performance in mind";
     homepage = "https://github.com/CyberTimon/RapidRAW";
     license = lib.licenses.agpl3Only;
+    sourceProvenance = with lib.sourceTypes; [
+      fromSource
+      binaryNativeCode # WebGPU plugin on Linux
+    ];
     mainProgram = "rapidraw";
     maintainers = with lib.maintainers; [
       philipdb
```
