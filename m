From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dbqn: remove top-level override
Date: Mon, 26 Jan 2026 03:35:21 +0000
Message-ID: <483861.patch.9309c7c3132c@nixpkgs.nixlore.dev>
In-Reply-To: <483861@nixpkgs.nixlore.dev>
References: <483861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483861/commits/9309c7c3132c3685a939807884534aadd76fccd0
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/db/dbqn/package.nix | 16 ++++++++--------
 pkgs/top-level/all-packages.nix  |  7 +------
 2 files changed, 9 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/db/dbqn/package.nix b/pkgs/by-name/db/dbqn/package.nix
index cb7e6927ab10..00c5b8ecc31d 100644
--- a/pkgs/by-name/db/dbqn/package.nix
+++ b/pkgs/by-name/db/dbqn/package.nix
@@ -1,13 +1,13 @@
 {
   lib,
-  stdenv,
+  stdenvNoCC,
   fetchFromGitHub,
-  jdk,
+  jre,
   makeWrapper,
   buildNativeImage ? false,
 }:
 
-stdenv.mkDerivation rec {
+stdenvNoCC.mkDerivation rec {
   pname = "dbqn" + lib.optionalString buildNativeImage "-native";
   version = "0.2.2";
 
@@ -19,7 +19,7 @@ stdenv.mkDerivation rec {
   };
 
   nativeBuildInputs = [
-    jdk
+    jre
     makeWrapper
   ];
 
@@ -36,7 +36,7 @@ stdenv.mkDerivation rec {
   ''
   + lib.optionalString buildNativeImage ''
     native-image --report-unsupported-elements-at-runtime \
-      -H:CLibraryPath=${lib.getLib jdk}/lib -J-Dfile.encoding=UTF-8 \
+      -H:CLibraryPath=${lib.getLib jre}/lib -J-Dfile.encoding=UTF-8 \
       -jar BQN.jar dbqn
   ''
   + ''
@@ -59,7 +59,7 @@ stdenv.mkDerivation rec {
         mkdir -p $out/share/dbqn
         mv BQN.jar $out/share/dbqn/
 
-        makeWrapper "${lib.getBin jdk}/bin/java" "$out/bin/dbqn" \
+        makeWrapper "${lib.getBin jre}/bin/java" "$out/bin/dbqn" \
           --add-flags "-jar $out/share/dbqn/BQN.jar"
       ''
   )
@@ -77,7 +77,7 @@ stdenv.mkDerivation rec {
     maintainers = with lib.maintainers; [
       sternenseemann
     ];
-    inherit (jdk.meta) platforms;
-    broken = stdenv.hostPlatform.isDarwin; # never built on Hydra https://hydra.nixos.org/job/nixpkgs/staging-next/dbqn-native.x86_64-darwin
+    inherit (jre.meta) platforms;
+    broken = stdenvNoCC.hostPlatform.isDarwin; # never built on Hydra https://hydra.nixos.org/job/nixpkgs/staging-next/dbqn-native.x86_64-darwin
   };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 01921036db84..9f43537b7c1b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5200,14 +5200,9 @@ with pkgs;
     };
   };
 
-  dbqn = callPackage ../by-name/db/dbqn/package.nix {
-    jdk = jre;
-    stdenv = stdenvNoCC;
-  };
-
   dbqn-native = dbqn.override {
     buildNativeImage = true;
-    jdk = graalvmPackages.graalvm-ce;
+    jre = graalvmPackages.graalvm-ce;
   };
 
   clojupyter = callPackage ../applications/editors/jupyter-kernels/clojupyter {
