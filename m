From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cudaPackages: use patched patchelf to fix build failures
Date: Mon, 19 Oct 2026 12:15:12 +0000
Message-ID: <575979.patch.e59d8331a872@nixpkgs.nixlore.dev>
In-Reply-To: <575979@nixpkgs.nixlore.dev>
References: <575979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575979/commits/e59d8331a8728c061160dc7a087dce3dfd564cfb
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/cuda-modules/buildRedist/default.nix | 12 ++++++++++++
 pkgs/development/cuda-modules/default.nix            |  1 +
 2 files changed, 13 insertions(+)

diff --git a/pkgs/development/cuda-modules/buildRedist/default.nix b/pkgs/development/cuda-modules/buildRedist/default.nix
index bdf8a75494a1..0e2fd8cb5c29 100644
--- a/pkgs/development/cuda-modules/buildRedist/default.nix
+++ b/pkgs/development/cuda-modules/buildRedist/default.nix
@@ -14,6 +14,7 @@
   lib,
   manifests,
   markForCudatoolkitRootHook,
+  patchelf,
   removeStubsFromRunpathHook,
   srcOnly,
   stdenv,
@@ -277,6 +278,17 @@ extendMkDerivation {
 
       nativeBuildInputs = [
         ./buildRedistHook.bash
+        # patchelf 0.19.2 aborts in shiftFile when addDriverRunpath re-patches binaries (e.g. libcufile, cuda_nvcc).
+        # FIXME: drop once https://github.com/NixOS/patchelf/pull/672 is in the default patchelf
+        (patchelf.overrideAttrs (
+          finalAttrs: _: {
+            version = "0.15.2";
+            src = fetchurl {
+              url = "https://github.com/NixOS/patchelf/releases/download/${finalAttrs.version}/patchelf-${finalAttrs.version}.tar.bz2";
+              hash = "sha256-F3RfVkFZyOIo/EEtplogSLhGxLa0Igt3y/IkFuAvLXw=";
+            };
+          }
+        ))
         autoPatchelfHook
         # This hook will make sure libcuda can be found
         # in typically /lib/opengl-driver by adding that
diff --git a/pkgs/development/cuda-modules/default.nix b/pkgs/development/cuda-modules/default.nix
index e8ab8e91c28f..f69e4f37df68 100644
--- a/pkgs/development/cuda-modules/default.nix
+++ b/pkgs/development/cuda-modules/default.nix
@@ -139,6 +139,7 @@ let
           autoAddDriverRunpath
           autoPatchelfHook
           fetchurl
+          patchelf
           srcOnly
           stdenv
           stdenvNoCC
