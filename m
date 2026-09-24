From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] cef-binary: revamp
Date: Thu, 24 Sep 2026 18:55:57 +0000
Message-ID: <566601.patch.59b1979ea065@nixpkgs.nixlore.dev>
In-Reply-To: <566601@nixpkgs.nixlore.dev>
References: <566601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566601/commits/59b1979ea0652ab13598be5b72c270a7fcef3ec1
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ce/cef-binary/package.nix | 80 +++++++++++++++-----------
 1 file changed, 48 insertions(+), 32 deletions(-)

diff --git a/pkgs/by-name/ce/cef-binary/package.nix b/pkgs/by-name/ce/cef-binary/package.nix
index 2d2ef6d5b7bd..cadae4bd763e 100644
--- a/pkgs/by-name/ce/cef-binary/package.nix
+++ b/pkgs/by-name/ce/cef-binary/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchurl,
+  autoPatchelfHook,
   glib,
   nss,
   nspr,
@@ -29,6 +30,7 @@
   libx11,
   libxshmfence,
   libxcb,
+  vulkan-loader,
   version ? "151.3.16",
   gitRevision ? "be1e15d",
   chromiumVersion ? "151.0.7922.109",
@@ -40,9 +42,29 @@
 }:
 
 let
-  gl_rpath = lib.makeLibraryPath [ stdenv.cc.cc ];
+  selectSystem =
+    attrs:
+    attrs.${stdenv.hostPlatform.system} or (throw "Unsupported system ${stdenv.hostPlatform.system}");
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "cef-binary";
+  inherit version;
 
-  rpath = lib.makeLibraryPath [
+  src = fetchurl {
+    url = "https://cef-builds.spotifycdn.com/${finalAttrs.passthru.cefDistName}.tar.bz2";
+    hash = selectSystem srcHashes;
+  };
+
+  __structuredAttrs = true;
+  strictDeps = true;
+  separateDebugInfo = true;
+
+  stripAllList = [ "Release" ];
+
+  dontPatchELF = true;
+
+  nativeBuildInputs = [ autoPatchelfHook ];
+  buildInputs = [
     glib
     nss
     nspr
@@ -70,47 +92,41 @@ let
     libxfixes
     libxrandr
     libxshmfence
+    vulkan-loader
+    stdenv.cc.cc
   ];
 
-  selectSystem =
-    attrs:
-    attrs.${stdenv.hostPlatform.system} or (throw "Unsupported system ${stdenv.hostPlatform.system}");
-in
-stdenv.mkDerivation {
-  pname = "cef-binary";
-  inherit version;
-
-  src = fetchurl {
-    url = "https://cef-builds.spotifycdn.com/cef_binary_${version}+g${gitRevision}+chromium-${chromiumVersion}_${
-      selectSystem {
-        aarch64-linux = "linuxarm64";
-        x86_64-linux = "linux64";
-      }
-    }_minimal.tar.bz2";
-    hash = selectSystem srcHashes;
-  };
-
-  dontStrip = true;
-
-  dontPatchELF = true;
+  postPatch = ''
+    sed 's/-O0/-O2/' -i cmake/cef_variables.cmake
+  '';
 
   installPhase = ''
     runHook preInstall
 
-    sed 's/-O0/-O2/' -i cmake/cef_variables.cmake
-    patchelf --set-rpath "${rpath}" --set-interpreter "${stdenv.cc.bintools.dynamicLinker}" ${buildType}/chrome-sandbox
-    patchelf --add-needed libudev.so --set-rpath "${rpath}" ${buildType}/libcef.so
-    patchelf --set-rpath "${gl_rpath}" ${buildType}/libEGL.so
-    patchelf --add-needed libGL.so.1 --set-rpath "${gl_rpath}" ${buildType}/libGLESv2.so
-    patchelf --set-rpath "${gl_rpath}" ${buildType}/libvk_swiftshader.so
-    patchelf --set-rpath "${gl_rpath}" ${buildType}/libvulkan.so.1
     cp --recursive . $out
 
     runHook postInstall
   '';
 
+  postFixup = ''
+    patchelf --add-needed libudev.so "$out/${buildType}/libcef.so"
+    patchelf --add-needed libGL.so.1 "$out/${buildType}/libGLESv2.so"
+
+    # Unvendor vulkan-loader
+    rm "$out/${buildType}/libvulkan.so.1"
+    ln -s -t "$out/${buildType}" "${lib.getLib vulkan-loader}/lib/libvulkan.so.1"
+    # ANGLE (libEGL/libGLESv2) and SwiftShader (libvk_swiftshader) have ABIs that
+    # change over time, so we have to rely on the vendored version
+  '';
+
   passthru = {
-    inherit buildType;
+    inherit buildType gitRevision chromiumVersion;
+    cefPlatform = selectSystem {
+      x86_64-linux = "linux64";
+      aarch64-linux = "linuxarm64";
+    };
+    cefFullVersion = "${version}+g${gitRevision}+chromium-${chromiumVersion}";
+    cefDistName = "cef_binary_${finalAttrs.passthru.cefFullVersion}_${finalAttrs.passthru.cefPlatform}_minimal";
     updateScript = ./update.sh;
   };
 
@@ -122,4 +138,4 @@ stdenv.mkDerivation {
     license = lib.licenses.bsd3;
     platforms = builtins.attrNames srcHashes;
   };
-}
+})
