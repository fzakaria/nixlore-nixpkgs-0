From: "Pascal Dietrich" <cameo007@mintux.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] geekbench_7: init at 7.0.0
Date: Sun, 30 Aug 2026 13:48:52 +0000
Message-ID: <558040.patch.ef1fd2618b73@nixpkgs.nixlore.dev>
In-Reply-To: <558040@nixpkgs.nixlore.dev>
References: <558040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558040/commits/ef1fd2618b73291cd90f831424b9c36b8541846d
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 756202a1bdfd95d0dd173e1c835f571187abaff9)
---
 pkgs/by-name/ge/geekbench/6.nix       | 81 +++++++++++++++++++++++++++
 pkgs/by-name/ge/geekbench/package.nix | 17 +++---
 pkgs/top-level/all-packages.nix       |  3 +-
 3 files changed, 93 insertions(+), 8 deletions(-)
 create mode 100644 pkgs/by-name/ge/geekbench/6.nix

diff --git a/pkgs/by-name/ge/geekbench/6.nix b/pkgs/by-name/ge/geekbench/6.nix
new file mode 100644
index 000000000000..e351e85219e2
--- /dev/null
+++ b/pkgs/by-name/ge/geekbench/6.nix
@@ -0,0 +1,81 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  autoPatchelfHook,
+  addDriverRunpath,
+  makeWrapper,
+  ocl-icd,
+  vulkan-loader,
+}:
+
+let
+  inherit (stdenv.hostPlatform.uname) processor;
+  version = "6.7.1";
+  sources = {
+    "x86_64-linux" = {
+      url = "https://cdn.geekbench.com/Geekbench-${version}-Linux.tar.gz";
+      hash = "sha256-Ddypd9622dtL2GZIX5QI5y4oadDeoHN7GNS/5HKFis4=";
+    };
+    "aarch64-linux" = {
+      url = "https://cdn.geekbench.com/Geekbench-${version}-LinuxARMPreview.tar.gz";
+      hash = "sha256-blmsuD5t6jZx4uKVNl/DfED90oDNvd1QrPJIkQ4UoOM=";
+    };
+    "riscv64-linux" = {
+      url = "https://cdn.geekbench.com/Geekbench-${version}-LinuxRISCVPreview.tar.gz";
+      hash = "sha256-TByNeLqqHrnrLcX/meXNy6Evvebf0/xWnUohd/TwiAk=";
+    };
+  };
+  geekbench_avx2 = lib.optionalString stdenv.hostPlatform.isx86_64 "geekbench_avx2";
+in
+stdenv.mkDerivation {
+  inherit version;
+  pname = "geekbench";
+
+  src = fetchurl (
+    sources.${stdenv.system} or (throw "unsupported system ${stdenv.hostPlatform.system}")
+  );
+
+  dontConfigure = true;
+  dontBuild = true;
+
+  nativeBuildInputs = [
+    autoPatchelfHook
+    makeWrapper
+  ];
+
+  buildInputs = [ (lib.getLib stdenv.cc.cc) ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin
+    cp -r geekbench.plar geekbench-workload.plar geekbench6 geekbench_${processor} ${geekbench_avx2} $out/bin
+
+    for f in geekbench6 geekbench_${processor} ${geekbench_avx2} ; do
+      wrapProgram $out/bin/$f \
+        --prefix LD_LIBRARY_PATH : "${
+          lib.makeLibraryPath [
+            addDriverRunpath.driverLink
+            ocl-icd
+            vulkan-loader
+          ]
+        }"
+    done
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Cross-platform benchmark";
+    homepage = "https://geekbench.com/";
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    license = lib.licenses.unfree;
+    maintainers = with lib.maintainers; [
+      michalrus
+      asininemonkey
+    ];
+    platforms = builtins.attrNames sources;
+    mainProgram = "geekbench6";
+  };
+}
diff --git a/pkgs/by-name/ge/geekbench/package.nix b/pkgs/by-name/ge/geekbench/package.nix
index e351e85219e2..2d36d618c949 100644
--- a/pkgs/by-name/ge/geekbench/package.nix
+++ b/pkgs/by-name/ge/geekbench/package.nix
@@ -11,19 +11,19 @@
 
 let
   inherit (stdenv.hostPlatform.uname) processor;
-  version = "6.7.1";
+  version = "7.0.0";
   sources = {
     "x86_64-linux" = {
       url = "https://cdn.geekbench.com/Geekbench-${version}-Linux.tar.gz";
-      hash = "sha256-Ddypd9622dtL2GZIX5QI5y4oadDeoHN7GNS/5HKFis4=";
+      hash = "sha256-lhoArArEMv+mh0dk6GxZ0uCY//ZbWzmLuTgb9/xGyBs=";
     };
     "aarch64-linux" = {
       url = "https://cdn.geekbench.com/Geekbench-${version}-LinuxARMPreview.tar.gz";
-      hash = "sha256-blmsuD5t6jZx4uKVNl/DfED90oDNvd1QrPJIkQ4UoOM=";
+      hash = "sha256-R2/o8XatHnZZr6fKuKW4jMx442ulLfiUe6K2D1zey5w=";
     };
     "riscv64-linux" = {
       url = "https://cdn.geekbench.com/Geekbench-${version}-LinuxRISCVPreview.tar.gz";
-      hash = "sha256-TByNeLqqHrnrLcX/meXNy6Evvebf0/xWnUohd/TwiAk=";
+      hash = "sha256-AKESobr64A9bgMIb12ej2k+t6c2cEO9BBwv0uGHcBRw=";
     };
   };
   geekbench_avx2 = lib.optionalString stdenv.hostPlatform.isx86_64 "geekbench_avx2";
@@ -32,9 +32,12 @@ stdenv.mkDerivation {
   inherit version;
   pname = "geekbench";
 
+  __structuredAttrs = true;
+
   src = fetchurl (
     sources.${stdenv.system} or (throw "unsupported system ${stdenv.hostPlatform.system}")
   );
+  strictDeps = true;
 
   dontConfigure = true;
   dontBuild = true;
@@ -50,9 +53,9 @@ stdenv.mkDerivation {
     runHook preInstall
 
     mkdir -p $out/bin
-    cp -r geekbench.plar geekbench-workload.plar geekbench6 geekbench_${processor} ${geekbench_avx2} $out/bin
+    cp -r geekbench.plxr geekbench-workload.plxr geekbench7 geekbench_${processor} ${geekbench_avx2} $out/bin
 
-    for f in geekbench6 geekbench_${processor} ${geekbench_avx2} ; do
+    for f in geekbench7 geekbench_${processor} ${geekbench_avx2} ; do
       wrapProgram $out/bin/$f \
         --prefix LD_LIBRARY_PATH : "${
           lib.makeLibraryPath [
@@ -76,6 +79,6 @@ stdenv.mkDerivation {
       asininemonkey
     ];
     platforms = builtins.attrNames sources;
-    mainProgram = "geekbench6";
+    mainProgram = "geekbench7";
   };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4b65388b9af7..2fccdb45129a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1705,7 +1705,8 @@ with pkgs;
 
   geekbench_4 = callPackage ../by-name/ge/geekbench/4.nix { };
   geekbench_5 = callPackage ../by-name/ge/geekbench/5.nix { };
-  geekbench_6 = geekbench;
+  geekbench_6 = callPackage ../by-name/ge/geekbench/6.nix { };
+  geekbench_7 = geekbench;
 
   ghidra = callPackage ../tools/security/ghidra/build.nix {
     protobuf = protobuf_21;
