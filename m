From: "Nicky Mouha" <nmouha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] codeql: 2.27.2 -> 2.27.4
Date: Fri, 30 Oct 2026 02:00:15 +0000
Message-ID: <580775.patch.67328ba65a4a@nixpkgs.nixlore.dev>
In-Reply-To: <580775@nixpkgs.nixlore.dev>
References: <580775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580775/commits/67328ba65a4a1492d222a223a7bb461175d92014
X-GitHub-Login: nmouha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/codeql/package.nix | 51 +++++++++++++++++++++++++-----
 1 file changed, 43 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/co/codeql/package.nix b/pkgs/by-name/co/codeql/package.nix
index 447b76fd4c68..8775d38a53c6 100644
--- a/pkgs/by-name/co/codeql/package.nix
+++ b/pkgs/by-name/co/codeql/package.nix
@@ -11,22 +11,39 @@
   freetype,
   jdk21,
   curl,
+  autoPatchelfHook,
+  alsa-lib,
+  lttng-ust_2_12,
 }:
 
+let
+  platform = if stdenv.hostPlatform.isAarch64 then "linux-arm64" else "linux64";
+
+  toolsDir = "codeql/tools/${platform}";
+
+  javaDir = "java";
+in
 stdenv.mkDerivation rec {
   pname = "codeql";
-  version = "2.27.2";
+  version = "2.27.4";
 
   dontConfigure = true;
   dontBuild = true;
   dontStrip = true;
 
   src = fetchzip {
-    url = "https://github.com/github/codeql-cli-binaries/releases/download/v${version}/codeql.zip";
-    hash = "sha256-ID/iVfTYwxFrPk3998gbq9lNRCDBNQIvT7WB1GAGKww=";
+    url = "https://github.com/github/codeql-cli-binaries/releases/download/v${version}/codeql-${platform}.zip";
+    hash =
+      {
+        x86_64-linux = "sha256-gDEusgeeuKGEYcJkgZOzQKJvlGohnhAY2loguWxOwrU=";
+        aarch64-linux = "sha256-skJmDV8dLXZiZUwp2aMfxnOel/BeuCRWYWnybuJqg5g=";
+      }
+      .${stdenv.hostPlatform.system};
   };
 
-  nativeBuildInputs = [
+  nativeBuildInputs = [ autoPatchelfHook ];
+
+  buildInputs = [
     zlib
     libx11
     libxext
@@ -37,6 +54,8 @@ stdenv.mkDerivation rec {
     jdk21
     (lib.getLib stdenv.cc.cc)
     curl
+    alsa-lib
+    lttng-ust_2_12
   ];
 
   installPhase = ''
@@ -45,19 +64,32 @@ stdenv.mkDerivation rec {
     mkdir -p $out/{codeql,bin}
     cp -R * $out/codeql/
 
-    ln -sf $out/codeql/tools/linux64/lib64trace.so $out/codeql/tools/linux64/libtrace.so
+    if [ -e $out/${toolsDir}/lib64trace.so ]; then
+      ln -sf $out/${toolsDir}/lib64trace.so $out/${toolsDir}/libtrace.so
+    fi
 
     # many of the codeql extractors use CODEQL_DIST + CODEQL_PLATFORM to
     # resolve java home, so to be able to create databases, we want to make
     # sure that they point somewhere sane/usable since we can not autopatch
     # the codeql packaged java dist, but we DO want to patch the extractors
     # as well as the builders which are ELF binaries for the most part
-    rm -rf $out/codeql/tools/linux64/java
-    ln -s ${jdk21} $out/codeql/tools/linux64/java
+    rm -rf $out/${toolsDir}/${javaDir}
+    ln -s ${jdk21} $out/${toolsDir}/${javaDir}
 
     ln -s $out/codeql/codeql $out/bin/
   '';
 
+  doInstallCheck = true;
+
+  installCheckPhase = ''
+    # Confirm that "codeql database create" runs successfully.
+    tmpdir=$(mktemp -d)
+    echo "int main() { return 0; }" > "$tmpdir/test.c"
+    $out/bin/codeql database create "$tmpdir/codeql-db" \
+      --language=cpp --source-root="$tmpdir" \
+      --command="cc $tmpdir/test.c"
+  '';
+
   meta = {
     description = "Semantic code analysis engine";
     homepage = "https://codeql.github.com";
@@ -65,7 +97,10 @@ stdenv.mkDerivation rec {
       dump_stack
       tree-sapii
     ];
-    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+    ];
     license = lib.licenses.unfree;
   };
 }
