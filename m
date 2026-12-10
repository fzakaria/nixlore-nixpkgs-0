From: "Herwig Hochleitner" <herwig@bendlas.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] graalvm: generate static library symbol manifests
Date: Thu, 10 Dec 2026 00:24:39 +0000
Message-ID: <600107.patch.ec26d7ef89f8@nixpkgs.nixlore.dev>
In-Reply-To: <600107@nixpkgs.nixlore.dev>
References: <600107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600107/commits/ec26d7ef89f8ce0c4a83dc18f0e228cfab62b88f
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GraalVM 25.6+ requires a `.symbols` manifest next to every static library
on `-H:CLibraryPath`. Recreate each library directory with the same contents
plus generated manifests so native-image builds such as babashka no longer
fail with "Missing static library symbol manifest".

Assisted-by: pi agent, deepseek-v4.1-flash-1017
---
 .../community-edition/buildGraalvm.nix        | 36 ++++++++++++++++++-
 1 file changed, 35 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/graalvm/community-edition/buildGraalvm.nix b/pkgs/development/compilers/graalvm/community-edition/buildGraalvm.nix
index ce43b3d1170f..56ebce3e4b2f 100644
--- a/pkgs/development/compilers/graalvm/community-edition/buildGraalvm.nix
+++ b/pkgs/development/compilers/graalvm/community-edition/buildGraalvm.nix
@@ -69,6 +69,40 @@ let
     ++ extraCLibs
   );
 
+  # GraalVM 25.6+ requires a `.symbols` manifest next to every static library
+  # found on `-H:CLibraryPath`. Recreate each library directory with the same
+  # contents plus generated manifests, since e.g. glibc.static and zlib.static
+  # don't ship them.
+  nativeImageCLibs = runCommandCC "graalvm-native-image-clibs" { } ''
+    i=0
+    for libdir in ${lib.escapeShellArgs (map (pkg: "${pkg}/lib") cLibs)}; do
+      outdir=$out/$i
+      mkdir -p "$outdir"
+      for file in "$libdir"/*; do
+        [ -e "$file" ] || continue
+        ln -sf "$file" "$outdir/$(basename "$file")"
+      done
+      for lib in "$outdir"/*.a; do
+        [ -e "$lib" ] || continue
+        # Preserve a manifest shipped by the package, if there is one.
+        if [ -e "$lib.symbols" ]; then
+          continue
+        fi
+        # Only JNI entry points need to be listed. GraalVM treats static
+        # libraries without any such symbols as non-JNI libraries.
+        nm -g "$lib" 2>/dev/null \
+          | awk -v darwin=${if stdenv.hostPlatform.isDarwin then "1" else "0"} '
+              NF >= 3 && ($2 == "T" || $2 == "W") {
+                name = $3
+                if (darwin) sub(/^_/, "", name)
+                if (name ~ /^(JNI_OnLoad_|JNI_OnUnload_|Java_)/) print name
+              }' \
+          | LC_ALL=C sort -u > "$lib.symbols" || true
+      done
+      i=$((i + 1))
+    done
+  '';
+
   # GraalVM 21.3.0+ expects musl-gcc as <system>-musl-gcc.
   # Wrapper (not symlink) because GCC >= 16 implicitly links -latomic_asneeded,
   # which is not on musl-gcc's library search path.
@@ -151,7 +185,7 @@ let
 
       postInstall =
         let
-          cLibsFlags = (map (l: "-H:CLibraryPath=${l}/lib") cLibs);
+          cLibsFlags = lib.imap0 (i: _: "-H:CLibraryPath=${nativeImageCLibs}/${toString i}") cLibs;
           preservedNixVarFlags = [
             "-ENIX_BINTOOLS"
             "-ENIX_BINTOOLS_WRAPPER_TARGET_HOST_${stdenv.cc.suffixSalt}"
