From: "loner" <2788892716@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] graalvm: fix native-image segfault from patchelf rpath rewrite
Date: Sun, 25 Oct 2026 09:12:06 +0000
Message-ID: <578694.patch.ec035b26756b@nixpkgs.nixlore.dev>
In-Reply-To: <578694@nixpkgs.nixlore.dev>
References: <578694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578694/commits/ec035b26756bac85f2c9255d68dc8427ab09a54a
X-GitHub-Login: lonerOrz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../community-edition/buildGraalvm.nix        | 21 ++++++++++++++++++-
 1 file changed, 20 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/graalvm/community-edition/buildGraalvm.nix b/pkgs/development/compilers/graalvm/community-edition/buildGraalvm.nix
index ce43b3d1170f..cdb348c3f681 100644
--- a/pkgs/development/compilers/graalvm/community-edition/buildGraalvm.nix
+++ b/pkgs/development/compilers/graalvm/community-edition/buildGraalvm.nix
@@ -20,6 +20,7 @@
   libxext,
   libx11,
   zlib,
+  patchelf,
   # extra params
   extraCLibs ? [ ],
   gtkSupport ? stdenv.hostPlatform.isLinux,
@@ -52,6 +53,7 @@ let
     "libxext"
     "libx11"
     "zlib"
+    "patchelf"
     "extraCLibs"
     "gtkSupport"
     "useMusl"
@@ -85,7 +87,7 @@ let
   binPath = lib.makeBinPath (lib.optionals useMusl [ musl-gcc ] ++ [ stdenv.cc ]);
 
   runtimeLibraryPath = lib.makeLibraryPath (
-    [ cups ]
+    [ cups zlib ]
     ++ lib.optionals gtkSupport [
       cairo
       glib
@@ -127,9 +129,13 @@ let
 
       dontStrip = true;
 
+      # patchelf --set-rpath corrupts native-image; it is patched below instead.
+      dontAutoPatchelf = true;
+
       nativeBuildInputs = [
         unzip
         makeWrapper
+        patchelf
       ]
       ++ lib.optional stdenv.hostPlatform.isLinux autoPatchelfHook;
 
@@ -209,6 +215,19 @@ let
         done
       '';
 
+      postFixup = lib.optionalString (stdenv.hostPlatform.isLinux) ''
+        nativeImageBin="$out/lib/svm/bin/native-image"
+        if [ -f "$nativeImageBin" ]; then
+          nativeImageTmp="$(mktemp -d)/native-image"
+          mv "$nativeImageBin" "$nativeImageTmp"
+          autoPatchelf -- "$out"
+          mv "$nativeImageTmp" "$nativeImageBin"
+          patchelf --set-interpreter "${stdenv.cc.bintools.dynamicLinker}" "$nativeImageBin"
+        else
+          autoPatchelf -- "$out"
+        fi
+      '';
+
       doInstallCheck = true;
       installCheckPhase = ''
         runHook preInstallCheck
