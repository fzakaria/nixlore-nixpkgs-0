From: "Antoine du Hamel" <duhamelantoine1995@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] perfetto: fix cross-compilation support
Date: Sun, 25 Oct 2026 16:20:47 +0000
Message-ID: <578878.patch.d07c9aa99b4b@nixpkgs.nixlore.dev>
In-Reply-To: <578878@nixpkgs.nixlore.dev>
References: <578878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578878/commits/d07c9aa99b4b02e9c670eaa04ce2b460610a4ac4
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pe/perfetto/package.nix | 44 +++++++++++++++++++++++++++-
 1 file changed, 43 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/pe/perfetto/package.nix b/pkgs/by-name/pe/perfetto/package.nix
index 59f26d555ebf..18ad35c02689 100644
--- a/pkgs/by-name/pe/perfetto/package.nix
+++ b/pkgs/by-name/pe/perfetto/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   stdenv,
+  buildPackages,
   cctools,
   cmake,
   expat,
@@ -8,6 +9,7 @@
   fetchpatch2,
   gn,
   linenoise,
+  musl-fts,
   ninja,
   nix-update-script,
   pkg-config,
@@ -24,6 +26,7 @@
 
 let
   inherit (stdenv.hostPlatform) isStatic isDarwin extensions;
+  isCross = !stdenv.buildPlatform.canExecute stdenv.hostPlatform;
   libName = "libperfetto${if isStatic then ".a" else extensions.sharedLibrary}";
 
   # Required for both the SDK and tools output:
@@ -150,9 +153,20 @@ stdenv.mkDerivation (finalAttrs: {
     python3
     validatePkgConfig
   ]
+  ++ lib.optionals isCross (sdkPropagatedBuildInputs ++ toolsInputs)
   ++ lib.optional isDarwin cctools.libtool;
 
-  buildInputs = sdkPropagatedBuildInputs ++ toolsInputs;
+  depsBuildBuild = [
+    buildPackages.stdenv.cc
+    pkg-config
+  ];
+
+  buildInputs =
+    sdkPropagatedBuildInputs ++ toolsInputs ++ lib.optional stdenv.hostPlatform.isMusl musl-fts;
+
+  env = lib.optionalAttrs stdenv.hostPlatform.isMusl {
+    NIX_LDFLAGS = "-lfts";
+  };
 
   gnFlags = toGnFlags (
     commonGnFlags
@@ -170,6 +184,34 @@ stdenv.mkDerivation (finalAttrs: {
     // (lib.optionalAttrs (!isStatic) {
       extra_ldflags = "-Wl,-rpath,${placeholder "out"}/lib";
     })
+    // (lib.optionalAttrs isCross (
+      let
+        prefix = stdenv.cc.targetPrefix;
+      in
+      {
+        target_os = if isDarwin then "mac" else "linux";
+        target_cpu =
+          {
+            aarch64 = "arm64";
+            armv7l = "arm";
+            i686 = "x86";
+            powerpc64le = "ppc64";
+            s390x = "s390x";
+            riscv64 = "riscv64";
+            x86_64 = "x64";
+          }
+          .${stdenv.hostPlatform.parsed.cpu.name};
+        target_triplet = stdenv.hostPlatform.config;
+        cc = "cc";
+        cxx = "c++";
+        ar = "ar";
+        target_cc = "${prefix}cc";
+        target_cxx = "${prefix}c++";
+        target_ar = "${prefix}ar";
+        target_strip = "${prefix}strip";
+        pkg_config = "${prefix}pkg-config";
+      }
+    ))
   );
 
   ninjaFlags = executablesToInstall ++ toolsToInstall;
