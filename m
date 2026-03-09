From: "Luna Nova" <git@lunnova.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rocmPackages.rpp-opencl: drop as OpenCL variant is broken and unmaintained
Date: Mon, 09 Mar 2026 02:44:59 +0000
Message-ID: <498102.patch.f3ed5bfda58b@nixpkgs.nixlore.dev>
In-Reply-To: <498102@nixpkgs.nixlore.dev>
References: <498102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498102/commits/f3ed5bfda58bc3e6f1e03c09906b76507f988404
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/rocm-modules/default.nix     | 20 ++++++---------
 pkgs/development/rocm-modules/rpp/default.nix | 25 +++----------------
 2 files changed, 10 insertions(+), 35 deletions(-)

diff --git a/pkgs/development/rocm-modules/default.nix b/pkgs/development/rocm-modules/default.nix
index 9c8832fcf3b0..c89340f298ba 100644
--- a/pkgs/development/rocm-modules/default.nix
+++ b/pkgs/development/rocm-modules/default.nix
@@ -175,20 +175,9 @@ let
 
       rpp = self.callPackage ./rpp { };
 
-      rpp-hip = self.rpp.override {
-        useOpenCL = false;
-        useCPU = false;
-      };
-
-      rpp-opencl = self.rpp.override {
-        useOpenCL = true;
-        useCPU = false;
-      };
+      rpp-hip = self.rpp.override { useCPU = false; };
 
-      rpp-cpu = self.rpp.override {
-        useOpenCL = false;
-        useCPU = true;
-      };
+      rpp-cpu = self.rpp.override { useCPU = true; };
 
       mivisionx = self.callPackage ./mivisionx {
         stdenv = origStdenv;
@@ -256,6 +245,11 @@ let
       };
     }
     // lib.optionalAttrs config.allowAliases {
+      rpp-opencl = throw ''
+        'rpp-opencl' has been removed as it has been broken for a year and has no consuming packages.
+        Use 'rpp' or 'rpp-cpu' instead.
+      ''; # Added 2026-03-08
+
       rocmPath = throw ''
         'rocm-path' has been removed. If a ROCM_PATH value is required in nixpkgs please
         construct one with the minimal set of required deps.
diff --git a/pkgs/development/rocm-modules/rpp/default.nix b/pkgs/development/rocm-modules/rpp/default.nix
index 8a2f54277b38..b587e3d27283 100644
--- a/pkgs/development/rocm-modules/rpp/default.nix
+++ b/pkgs/development/rocm-modules/rpp/default.nix
@@ -12,22 +12,12 @@
   boost,
   python3Packages,
   buildDocs ? false, # Needs internet
-  useOpenCL ? false,
   useCPU ? false,
   gpuTargets ? clr.localGpuTargets or [ ],
 }:
 
 stdenv.mkDerivation (finalAttrs: {
-  pname =
-    "rpp-"
-    + (
-      if (!useOpenCL && !useCPU) then
-        "hip"
-      else if (!useOpenCL && !useCPU) then
-        "opencl"
-      else
-        "cpu"
-    );
+  pname = "rpp-${if useCPU then "cpu" else "hip"}";
 
   version = "7.2.0";
 
@@ -59,21 +49,13 @@ stdenv.mkDerivation (finalAttrs: {
     "-DCMAKE_INSTALL_BINDIR=bin"
     "-DCMAKE_INSTALL_LIBDIR=lib"
     "-DCMAKE_INSTALL_INCLUDEDIR=include"
+    "-DBACKEND=${if useCPU then "CPU" else "HIP"}"
   ]
   ++ lib.optionals (gpuTargets != [ ]) [
     "-DAMDGPU_TARGETS=${lib.concatStringsSep ";" gpuTargets}"
-  ]
-  ++ lib.optionals (!useOpenCL && !useCPU) [
-    "-DBACKEND=HIP"
-  ]
-  ++ lib.optionals (useOpenCL && !useCPU) [
-    "-DBACKEND=OCL"
-  ]
-  ++ lib.optionals useCPU [
-    "-DBACKEND=CPU"
   ];
 
-  postPatch = lib.optionalString (!useOpenCL && !useCPU) ''
+  postPatch = lib.optionalString (!useCPU) ''
     # Bad path
     substituteInPlace CMakeLists.txt \
       --replace "COMPILER_FOR_HIP \''${ROCM_PATH}/llvm/bin/clang++" "COMPILER_FOR_HIP ${clr}/bin/hipcc"
@@ -95,6 +77,5 @@ stdenv.mkDerivation (finalAttrs: {
     license = with lib.licenses; [ mit ];
     teams = [ lib.teams.rocm ];
     platforms = lib.platforms.linux;
-    broken = useOpenCL;
   };
 })
