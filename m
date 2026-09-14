From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coolercontrol: 4.3.1 -> 5.0.1
Date: Mon, 14 Sep 2026 01:17:35 +0000
Message-ID: <560610.c5657703187@nixpkgs.nixlore.dev>
In-Reply-To: <560610@nixpkgs.nixlore.dev>
References: <560610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560610#issuecomment-5657703187
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Builds and runs, though I've noticed 2 issues while clicking around the new UI. These don't seem like new issues, just things that I never tried before I guess.

`libdrm` gets `dlopen`ed at runtime due to [this setting](https://gitlab.com/coolercontrol/coolercontrol/-/blob/0ebbc17681338387059925c6d1f64ec97bec62e3/coolercontrold/daemon/Cargo.toml#L188). It's in `buildInputs`, but that doesn't setup availability at runtime, only the possibility to compile & link against it. Seems like this would hinder detection of newer AMD cards.
```
[2026-09-13T23:29:09Z WARN  coolercontrold::repositories::gpu::amd] libdrm could not be loaded. AMD GPU detection is degraded: RDNA3/4 cards cannot be identified without the gpu_od interface. Install the libdrm package for full support.
```

GPU stress testing needs `libglvnd` & `vulkan-loader` at runtime.
```
GPU stress test failed: Error: No hardware GPU adapter found. Ensure Vulkan or OpenGL ES drivers are installed.
```

Diff that fixes both issues:

```diff
diff --git a/pkgs/applications/system/coolercontrol/coolercontrold.nix b/pkgs/applications/system/coolercontrol/coolercontrold.nix
index 5c1138603d7a..9499bad7b46d 100644
--- a/pkgs/applications/system/coolercontrol/coolercontrold.nix
+++ b/pkgs/applications/system/coolercontrol/coolercontrold.nix
@@ -1,9 +1,12 @@
 {
+  lib,
   rustPlatform,
   testers,
   hwdata,
   pkg-config,
   libdrm,
+  libglvnd,
+  vulkan-loader,
   coolercontrol,
   runtimeShell,
   addDriverRunpath,
@@ -28,6 +31,8 @@ rustPlatform.buildRustPackage {
   buildInputs = [
     hwdata
     libdrm
+    libglvnd
+    vulkan-loader
   ];
 
   nativeBuildInputs = [
@@ -58,6 +63,18 @@ rustPlatform.buildRustPackage {
   postFixup = ''
     addDriverRunpath "$out/bin/coolercontrold"
 
+    patchelf --add-rpath ${
+      lib.strings.makeLibraryPath [
+        # could instead patch out dynamic_loading for libdrm_amdgpu_sys in daemon/Cargo.toml,
+        # but we have to add other libraries to the search path anyway
+        libdrm
+
+        # Finding GPUs for stress-testing
+        libglvnd
+        vulkan-loader
+      ]
+    } $out/bin/coolercontrold
+
     buildPythonPath "''${pythonPath[*]}"
     wrapProgram "$out/bin/coolercontrold" \
       --prefix PATH : $program_PATH \
```
