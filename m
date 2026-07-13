From: "Andreas Rammhold" <andreas@rammhold.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gdal: only build tests that can work on current feature flags
Date: Mon, 13 Jul 2026 12:52:43 +0000
Message-ID: <541437.patch.f6fd1ae79f5b@nixpkgs.nixlore.dev>
In-Reply-To: <541437@nixpkgs.nixlore.dev>
References: <541437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541437/commits/f6fd1ae79f5b89a9b958cd76c5480a24425200fb
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows disabling individual tests when they aren't supposed to
run (e.g. when the java bindings are missing the java test will fail
and give a false signal).
---
 pkgs/by-name/gd/gdal/package.nix | 19 ++++++++++++++++-
 pkgs/by-name/gd/gdal/tests.nix   | 36 ++++++++++++++++++++++----------
 2 files changed, 43 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/gd/gdal/package.nix b/pkgs/by-name/gd/gdal/package.nix
index 5e537209a2a7..17bb1080ad07 100644
--- a/pkgs/by-name/gd/gdal/package.nix
+++ b/pkgs/by-name/gd/gdal/package.nix
@@ -319,7 +319,24 @@ stdenv.mkDerivation (finalAttrs: {
     popd # autotest
   '';
 
-  passthru.tests = callPackage ./tests.nix { gdal = finalAttrs.finalPackage; };
+  passthru.tests = callPackage ./tests.nix {
+    gdal = finalAttrs.finalPackage;
+    inherit
+      useArmadillo
+      useArrow
+      useHDF
+      useJava
+      useLibAvif
+      useLibHEIF
+      useLibJXL
+      useMysql
+      useNetCDF
+      usePoppler
+      usePostgres
+      useTiledb
+      ;
+
+  };
 
   __darwinAllowLocalNetworking = true;
 
diff --git a/pkgs/by-name/gd/gdal/tests.nix b/pkgs/by-name/gd/gdal/tests.nix
index 7b648fefa9e9..52389ad045e6 100644
--- a/pkgs/by-name/gd/gdal/tests.nix
+++ b/pkgs/by-name/gd/gdal/tests.nix
@@ -4,6 +4,18 @@
   jdk,
   lib,
   testers,
+  useArmadillo,
+  useArrow,
+  useHDF,
+  useJava,
+  useLibAvif,
+  useLibHEIF,
+  useLibJXL,
+  useMysql,
+  useNetCDF,
+  usePoppler,
+  usePostgres,
+  useTiledb,
 }:
 
 let
@@ -54,16 +66,18 @@ in
     touch $out
   '';
 
-  java-bindings = runCommand "${pname}-java-bindings" { } ''
-    cat <<EOF > main.java
-    import org.gdal.gdal.gdal;
-    class Main {
-      public static void main(String[] args) {
-      gdal.AllRegister();
+  java-bindings = lib.optional useJava (
+    runCommand "${pname}-java-bindings" { } ''
+      cat <<EOF > main.java
+      import org.gdal.gdal.gdal;
+      class Main {
+        public static void main(String[] args) {
+        gdal.AllRegister();
+        }
       }
-    }
-    EOF
-    ${lib.getExe jdk} -Djava.library.path=${gdal}/lib/ -cp ${gdal}/share/java/gdal-${version}.jar main.java
-    touch $out
-  '';
+      EOF
+      ${lib.getExe jdk} -Djava.library.path=${gdal}/lib/ -cp ${gdal}/share/java/gdal-${version}.jar main.java
+      touch $out
+    ''
+  );
 }
