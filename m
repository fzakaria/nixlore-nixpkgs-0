From: "Marie Ramlow" <marie@marie.cologne>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openjdk: allow libraries to be dlopen'ed
Date: Fri, 04 Dec 2026 21:11:25 +0000
Message-ID: <597659.patch.b362c1cc990c@nixpkgs.nixlore.dev>
In-Reply-To: <597659@nixpkgs.nixlore.dev>
References: <597659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597659/commits/b362c1cc990c2b0d25988b0e9ea289cdb205147a
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows the JVM to dlopen libraries on-demand rather than loading
all of them at startup.
Also, libmagic is only needed for JDK 8.
---
 .../development/compilers/openjdk/generic.nix | 29 +++++++++----------
 1 file changed, 14 insertions(+), 15 deletions(-)

diff --git a/pkgs/development/compilers/openjdk/generic.nix b/pkgs/development/compilers/openjdk/generic.nix
index d72c3d51c3da..dceaad993f8b 100644
--- a/pkgs/development/compilers/openjdk/generic.nix
+++ b/pkgs/development/compilers/openjdk/generic.nix
@@ -239,8 +239,6 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     # TODO: Many of these should likely be in `nativeBuildInputs`.
     cpio
-    # `-lmagic` in NIX_LDFLAGS
-    file
     cups
     freetype
     alsa-lib
@@ -423,19 +421,6 @@ stdenv.mkDerivation (finalAttrs: {
           ]
         );
 
-    NIX_LDFLAGS = lib.concatStringsSep " " (
-      lib.optionals (!headless) [
-        "-lfontconfig"
-        "-lcups"
-        "-lXinerama"
-        "-lXrandr"
-        "-lmagic"
-      ]
-      ++ lib.optionals (!headless && enableGtk) [
-        (if atLeast11 then "-lgtk-3" else "-lgtk-x11-2.0")
-        "-lgio-2.0"
-      ]
-    );
   }
   // lib.optionalAttrs (!atLeast11) {
     # OpenJDK 8 Hotspot cares about the host(!) version otherwise
@@ -555,6 +540,20 @@ stdenv.mkDerivation (finalAttrs: {
   # detect a cyclic reference and abort the build.
   # To fix that, we need to patch the binaries from each output in separate auto-patchelf executions.
   dontAutoPatchelf = true;
+  # dlopen'ed libraries
+  appendRunpaths = lib.makeLibraryPath (
+    lib.optional (!atLeast11) file
+    ++ [ glib ]
+    ++ lib.optionals (!headless) (
+      [
+        fontconfig
+        cups
+        libxinerama
+        libxrandr
+      ]
+      ++ lib.optionals enableGtk [ gtk3 ]
+    )
+  );
   postFixup = ''
     autoPatchelf -- $out
   ''
