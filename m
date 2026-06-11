From: "dbeley" <6568955+dbeley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] geekbench: move to by-name
Date: Thu, 11 Jun 2026 17:55:43 +0000
Message-ID: <530806.patch.85bd4c15016e@nixpkgs.nixlore.dev>
In-Reply-To: <530806@nixpkgs.nixlore.dev>
References: <530806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530806/commits/85bd4c15016ee7162ae9e0bf26a93aad425499ef
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 27a8ad8da0d098f4325ca9a45926c51670ff37ac)
---
 pkgs/by-name/ge/geekbench/4.nix       | 59 ++++++++++++++++++++
 pkgs/by-name/ge/geekbench/5.nix       | 73 +++++++++++++++++++++++++
 pkgs/by-name/ge/geekbench/package.nix | 77 +++++++++++++++++++++++++++
 pkgs/tools/misc/geekbench/4.nix       | 59 --------------------
 pkgs/tools/misc/geekbench/5.nix       | 73 -------------------------
 pkgs/tools/misc/geekbench/6.nix       | 77 ---------------------------
 pkgs/top-level/all-packages.nix       |  7 ++-
 7 files changed, 212 insertions(+), 213 deletions(-)
 create mode 100644 pkgs/by-name/ge/geekbench/4.nix
 create mode 100644 pkgs/by-name/ge/geekbench/5.nix
 create mode 100644 pkgs/by-name/ge/geekbench/package.nix
 delete mode 100644 pkgs/tools/misc/geekbench/4.nix
 delete mode 100644 pkgs/tools/misc/geekbench/5.nix
 delete mode 100644 pkgs/tools/misc/geekbench/6.nix

diff --git a/pkgs/by-name/ge/geekbench/4.nix b/pkgs/by-name/ge/geekbench/4.nix
new file mode 100644
index 000000000000..a47a10ca4927
--- /dev/null
+++ b/pkgs/by-name/ge/geekbench/4.nix
@@ -0,0 +1,59 @@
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
+stdenv.mkDerivation rec {
+  pname = "geekbench";
+  version = "4.4.4";
+
+  src = fetchurl {
+    url = "https://cdn.geekbench.com/Geekbench-${version}-Linux.tar.gz";
+    sha256 = "sha256-KVsBE0ueWewmoVY/vzxX2sKhRTzityPNR+wmTwZBWiI=";
+  };
+
+  dontConfigure = true;
+  dontBuild = true;
+
+  nativeBuildInputs = [
+    autoPatchelfHook
+    makeWrapper
+  ];
+  buildInputs = [ stdenv.cc.cc ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin
+    cp -r geekbench.plar geekbench4 geekbench_x86_64 $out/bin
+
+    for f in geekbench4 geekbench_x86_64 ; do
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
+    maintainers = [ lib.maintainers.michalrus ];
+    platforms = [ "x86_64-linux" ];
+    mainProgram = "geekbench4";
+  };
+}
diff --git a/pkgs/by-name/ge/geekbench/5.nix b/pkgs/by-name/ge/geekbench/5.nix
new file mode 100644
index 000000000000..bed5a5c6c745
--- /dev/null
+++ b/pkgs/by-name/ge/geekbench/5.nix
@@ -0,0 +1,73 @@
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
+  version = "5.5.1";
+  sources = {
+    "x86_64-linux" = {
+      url = "https://cdn.geekbench.com/Geekbench-${version}-Linux.tar.gz";
+      hash = "sha256-MgN+VcPcjzYP4Wt/uxiNMTh+p1mA5I2M8CgzDjI5xAQ=";
+    };
+    "aarch64-linux" = {
+      url = "https://cdn.geekbench.com/Geekbench-${version}-LinuxARMPreview.tar.gz";
+      hash = "sha256-nrPKnsMqvw6+HGQAKxkQi/6lPEEca1VrDCaJUUuMvW8=";
+    };
+  };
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
+    cp -r geekbench.plar geekbench5 geekbench_${processor} $out/bin
+
+    for f in geekbench5 geekbench_${processor} ; do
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
+    maintainers = [ lib.maintainers.michalrus ];
+    platforms = builtins.attrNames sources;
+    mainProgram = "geekbench5";
+  };
+}
diff --git a/pkgs/by-name/ge/geekbench/package.nix b/pkgs/by-name/ge/geekbench/package.nix
new file mode 100644
index 000000000000..41ff65ced4e0
--- /dev/null
+++ b/pkgs/by-name/ge/geekbench/package.nix
@@ -0,0 +1,77 @@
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
+  version = "6.4.0";
+  sources = {
+    "x86_64-linux" = {
+      url = "https://cdn.geekbench.com/Geekbench-${version}-Linux.tar.gz";
+      hash = "sha256-Q4MwU3dIFheKKSMxzCBZI8XoForaN41BuRGVMhJaUKw=";
+    };
+    "aarch64-linux" = {
+      url = "https://cdn.geekbench.com/Geekbench-${version}-LinuxARMPreview.tar.gz";
+      hash = "sha256-PZ95w2X4sqTLZGZ5wygt7WjSK4Gfgtdh/UCPo+8Ysc8=";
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
diff --git a/pkgs/tools/misc/geekbench/4.nix b/pkgs/tools/misc/geekbench/4.nix
deleted file mode 100644
index a47a10ca4927..000000000000
--- a/pkgs/tools/misc/geekbench/4.nix
+++ /dev/null
@@ -1,59 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  autoPatchelfHook,
-  addDriverRunpath,
-  makeWrapper,
-  ocl-icd,
-  vulkan-loader,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "geekbench";
-  version = "4.4.4";
-
-  src = fetchurl {
-    url = "https://cdn.geekbench.com/Geekbench-${version}-Linux.tar.gz";
-    sha256 = "sha256-KVsBE0ueWewmoVY/vzxX2sKhRTzityPNR+wmTwZBWiI=";
-  };
-
-  dontConfigure = true;
-  dontBuild = true;
-
-  nativeBuildInputs = [
-    autoPatchelfHook
-    makeWrapper
-  ];
-  buildInputs = [ stdenv.cc.cc ];
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out/bin
-    cp -r geekbench.plar geekbench4 geekbench_x86_64 $out/bin
-
-    for f in geekbench4 geekbench_x86_64 ; do
-      wrapProgram $out/bin/$f \
-        --prefix LD_LIBRARY_PATH : "${
-          lib.makeLibraryPath [
-            addDriverRunpath.driverLink
-            ocl-icd
-            vulkan-loader
-          ]
-        }"
-    done
-
-    runHook postInstall
-  '';
-
-  meta = {
-    description = "Cross-platform benchmark";
-    homepage = "https://geekbench.com/";
-    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
-    license = lib.licenses.unfree;
-    maintainers = [ lib.maintainers.michalrus ];
-    platforms = [ "x86_64-linux" ];
-    mainProgram = "geekbench4";
-  };
-}
diff --git a/pkgs/tools/misc/geekbench/5.nix b/pkgs/tools/misc/geekbench/5.nix
deleted file mode 100644
index bed5a5c6c745..000000000000
--- a/pkgs/tools/misc/geekbench/5.nix
+++ /dev/null
@@ -1,73 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  autoPatchelfHook,
-  addDriverRunpath,
-  makeWrapper,
-  ocl-icd,
-  vulkan-loader,
-}:
-
-let
-  inherit (stdenv.hostPlatform.uname) processor;
-  version = "5.5.1";
-  sources = {
-    "x86_64-linux" = {
-      url = "https://cdn.geekbench.com/Geekbench-${version}-Linux.tar.gz";
-      hash = "sha256-MgN+VcPcjzYP4Wt/uxiNMTh+p1mA5I2M8CgzDjI5xAQ=";
-    };
-    "aarch64-linux" = {
-      url = "https://cdn.geekbench.com/Geekbench-${version}-LinuxARMPreview.tar.gz";
-      hash = "sha256-nrPKnsMqvw6+HGQAKxkQi/6lPEEca1VrDCaJUUuMvW8=";
-    };
-  };
-in
-stdenv.mkDerivation {
-  inherit version;
-  pname = "geekbench";
-
-  src = fetchurl (
-    sources.${stdenv.system} or (throw "unsupported system ${stdenv.hostPlatform.system}")
-  );
-
-  dontConfigure = true;
-  dontBuild = true;
-
-  nativeBuildInputs = [
-    autoPatchelfHook
-    makeWrapper
-  ];
-
-  buildInputs = [ (lib.getLib stdenv.cc.cc) ];
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out/bin
-    cp -r geekbench.plar geekbench5 geekbench_${processor} $out/bin
-
-    for f in geekbench5 geekbench_${processor} ; do
-      wrapProgram $out/bin/$f \
-        --prefix LD_LIBRARY_PATH : "${
-          lib.makeLibraryPath [
-            addDriverRunpath.driverLink
-            ocl-icd
-            vulkan-loader
-          ]
-        }"
-    done
-
-    runHook postInstall
-  '';
-
-  meta = {
-    description = "Cross-platform benchmark";
-    homepage = "https://geekbench.com/";
-    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
-    license = lib.licenses.unfree;
-    maintainers = [ lib.maintainers.michalrus ];
-    platforms = builtins.attrNames sources;
-    mainProgram = "geekbench5";
-  };
-}
diff --git a/pkgs/tools/misc/geekbench/6.nix b/pkgs/tools/misc/geekbench/6.nix
deleted file mode 100644
index 41ff65ced4e0..000000000000
--- a/pkgs/tools/misc/geekbench/6.nix
+++ /dev/null
@@ -1,77 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  autoPatchelfHook,
-  addDriverRunpath,
-  makeWrapper,
-  ocl-icd,
-  vulkan-loader,
-}:
-
-let
-  inherit (stdenv.hostPlatform.uname) processor;
-  version = "6.4.0";
-  sources = {
-    "x86_64-linux" = {
-      url = "https://cdn.geekbench.com/Geekbench-${version}-Linux.tar.gz";
-      hash = "sha256-Q4MwU3dIFheKKSMxzCBZI8XoForaN41BuRGVMhJaUKw=";
-    };
-    "aarch64-linux" = {
-      url = "https://cdn.geekbench.com/Geekbench-${version}-LinuxARMPreview.tar.gz";
-      hash = "sha256-PZ95w2X4sqTLZGZ5wygt7WjSK4Gfgtdh/UCPo+8Ysc8=";
-    };
-  };
-  geekbench_avx2 = lib.optionalString stdenv.hostPlatform.isx86_64 "geekbench_avx2";
-in
-stdenv.mkDerivation {
-  inherit version;
-  pname = "geekbench";
-
-  src = fetchurl (
-    sources.${stdenv.system} or (throw "unsupported system ${stdenv.hostPlatform.system}")
-  );
-
-  dontConfigure = true;
-  dontBuild = true;
-
-  nativeBuildInputs = [
-    autoPatchelfHook
-    makeWrapper
-  ];
-
-  buildInputs = [ (lib.getLib stdenv.cc.cc) ];
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out/bin
-    cp -r geekbench.plar geekbench-workload.plar geekbench6 geekbench_${processor} ${geekbench_avx2} $out/bin
-
-    for f in geekbench6 geekbench_${processor} ${geekbench_avx2} ; do
-      wrapProgram $out/bin/$f \
-        --prefix LD_LIBRARY_PATH : "${
-          lib.makeLibraryPath [
-            addDriverRunpath.driverLink
-            ocl-icd
-            vulkan-loader
-          ]
-        }"
-    done
-
-    runHook postInstall
-  '';
-
-  meta = {
-    description = "Cross-platform benchmark";
-    homepage = "https://geekbench.com/";
-    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
-    license = lib.licenses.unfree;
-    maintainers = with lib.maintainers; [
-      michalrus
-      asininemonkey
-    ];
-    platforms = builtins.attrNames sources;
-    mainProgram = "geekbench6";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 99a323485426..74f2935b8f05 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1725,10 +1725,9 @@ with pkgs;
 
   inherit (go-containerregistry) crane gcrane;
 
-  geekbench_4 = callPackage ../tools/misc/geekbench/4.nix { };
-  geekbench_5 = callPackage ../tools/misc/geekbench/5.nix { };
-  geekbench_6 = callPackage ../tools/misc/geekbench/6.nix { };
-  geekbench = geekbench_6;
+  geekbench_4 = callPackage ../by-name/ge/geekbench/4.nix { };
+  geekbench_5 = callPackage ../by-name/ge/geekbench/5.nix { };
+  geekbench_6 = geekbench;
 
   ghidra = callPackage ../tools/security/ghidra/build.nix {
     protobuf = protobuf_21;
