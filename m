From: "evan-goode" <evan-goode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: processing: 3D sketch can no longer run on x86_64-linux
Date: Sat, 21 Mar 2026 17:45:13 +0000
Message-ID: <501949.c4103805068@nixpkgs.nixlore.dev>
In-Reply-To: <501949@nixpkgs.nixlore.dev>
References: <501949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/501949#issuecomment-4103805068
X-GitHub-Login: evan-goode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Huh, doing that doesn't change anything for me

```
diff --git a/pkgs/by-name/pr/processing/package.nix b/pkgs/by-name/pr/processing/package.nix
index 8c46e511ba13..3824ac69b627 100644
--- a/pkgs/by-name/pr/processing/package.nix
+++ b/pkgs/by-name/pr/processing/package.nix
@@ -13,6 +13,7 @@
   stripJavaArchivesHook,
   wrapGAppsHook3,
   libGL,
+  libXxf86vm,
 }:
 let
   # Force use of JDK 17, see https://github.com/processing/processing4/issues/1043
@@ -80,12 +81,14 @@ stdenv.mkDerivation rec {
     makeWrapper
     stripJavaArchivesHook
     wrapGAppsHook3
+    libXxf86vm
   ];
   buildInputs = [
     jdk
     jogl
     rsync
     batik
+    libXxf86vm
   ];
 
   mitmCache = gradle.fetchDeps {
@@ -170,7 +173,7 @@ stdenv.mkDerivation rec {
 
     makeWrapper $out/unwrapped/Processing $out/bin/Processing \
       ''${gappsWrapperArgs[@]} \
-      --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath [ libGL ]}" \
+      --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath [ libGL libXxf86vm ]}" \
       --prefix _JAVA_OPTIONS " " "-Dawt.useSystemAAFontSettings=gasp"
 
     runHook postInstall
```

Processing from d3d4c0ec0a4fc706ea2c03d2a859e1fbb2869564 loaded `libgluegen_rt.so` from some /tmp directory:

```
[pid 1165425] openat(AT_FDCWD, "/nix/store/dyq49njbmg2ffv371ag0p8wjzd98jl49-processing-4.4.10/share/processing/core/library/gluegen-rt.jar", O_RDONLY) = 12
[pid 1165425] openat(AT_FDCWD, "/nix/store/dyq49njbmg2ffv371ag0p8wjzd98jl49-processing-4.4.10/share/processing/core/library/gluegen-rt-natives-linux-amd64.jar", O_RDONLY) = 13
[pid 1165466] openat(AT_FDCWD, "/nix/store/dyq49njbmg2ffv371ag0p8wjzd98jl49-processing-4.4.10/share/processing/core/library/gluegen-rt-natives-linux-amd64.jar", O_RDONLY) = 12
[pid 1165466] openat(AT_FDCWD, "/nix/store/dyq49njbmg2ffv371ag0p8wjzd98jl49-processing-4.4.10/share/processing/core/library/gluegen-rt.jar", O_RDONLY) = 13
[pid 1165466] openat(AT_FDCWD, "/tmp/jogamp_0000/file_cache/jln10569103228580467807/jln11597071857416292796/natives/linux-amd64/libgluegen_rt.so", O_WRONLY|O_CREAT|O_TRUNC, 0666) = 23
[pid 1165466] openat(AT_FDCWD, "/tmp/jogamp_0000/file_cache/jln10569103228580467807/jln11597071857416292796/natives/linux-amd64/libgluegen_rt.so", O_RDONLY) = 23
[pid 1165466] openat(AT_FDCWD, "/tmp/jogamp_0000/file_cache/jln10569103228580467807/jln11597071857416292796/natives/linux-amd64/libgluegen_rt.so", O_RDONLY|O_CLOEXEC) = 23
```

which makes me think the first error "java.io.IOException: Could not determine a temporary executable directory" is relevant.
