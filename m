From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.warp-lang: 1.19.0 -> 1.20.0
Date: Mon, 07 Dec 2026 12:38:25 +0000
Message-ID: <598745.patch.6aa5b2225f21@nixpkgs.nixlore.dev>
In-Reply-To: <598745@nixpkgs.nixlore.dev>
References: <598745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598745/commits/6aa5b2225f21ff13c2a3bc751a14d6f5a21911ab
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/NVIDIA/warp/compare/v1.19.0...v1.20.0

Changelog: https://github.com/NVIDIA/warp/blob/v1.20.0/CHANGELOG.md
---
 .../python-modules/warp-lang/default.nix      |  4 +--
 .../python-modules/warp-lang/libmathdx.nix    | 30 +++++++++++--------
 2 files changed, 20 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/python-modules/warp-lang/default.nix b/pkgs/development/python-modules/warp-lang/default.nix
index 034ffcd1e811..fac3e81ed75e 100644
--- a/pkgs/development/python-modules/warp-lang/default.nix
+++ b/pkgs/development/python-modules/warp-lang/default.nix
@@ -45,14 +45,14 @@ let
 in
 buildPythonPackage.override { stdenv = effectiveStdenv; } (finalAttrs: {
   pname = "warp-lang";
-  version = "1.19.0";
+  version = "1.20.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "NVIDIA";
     repo = "warp";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-I5x5dx5N1QdRVHHJ18lYC+FObpT/oTzAWuHhA3FE+Sw=";
+    hash = "sha256-5oN4jW+F10ZjN5/z2px1/cWbRHqStGn9h8jOLXiXYnY=";
   };
 
   postPatch = ''
diff --git a/pkgs/development/python-modules/warp-lang/libmathdx.nix b/pkgs/development/python-modules/warp-lang/libmathdx.nix
index 1a44ce52c732..079c7cb64425 100644
--- a/pkgs/development/python-modules/warp-lang/libmathdx.nix
+++ b/pkgs/development/python-modules/warp-lang/libmathdx.nix
@@ -22,10 +22,10 @@ let
       };
     };
     "13" = {
-      version = "0.4.1";
+      version = "0.4.2";
       hashes = {
-        aarch64-linux = "sha256-JpLDb4AgQX4TYWVIirfF25Q8pKN48ftgQNY0LgfTjVw=";
-        x86_64-linux = "sha256-fOCytY3TT0LS2mMcFNl/YzvpcoenSMq1ewVdYRgjB00=";
+        aarch64-linux = "sha256-C/UII06sGPMWSJjbU6aKL1oLXIwh4uitKquqhQEsvTU=";
+        x86_64-linux = "sha256-BXStU/CXONXsN/WlXq46KnMy3ODt8D1tIz0q+kA7BgE=";
       };
     };
   };
@@ -43,14 +43,20 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   src =
     let
       baseURL = "https://developer.nvidia.com/downloads/compute/cublasdx/redist/cublasdx";
-      cudaVersion = "${cudaMajorVersion}.0"; # URL example: ${baseURL}/cuda12/${name}-${version}-cuda12.0.tar.gz
-      name = lib.concatStringsSep "-" [
-        finalAttrs.pname
-        "Linux"
-        stdenvNoCC.hostPlatform.parsed.cpu.name
-        finalAttrs.version
-        "cuda${cudaVersion}"
-      ];
+      cudaVersion = "${cudaMajorVersion}.0";
+      # Starting with 0.4.2, the archive name is lowercased and uses `_` before the CUDA version:
+      # - libmathdx-Linux-x86_64-0.3.1-cuda12.0.tar.gz
+      # - libmathdx-linux-x86_64-0.4.2_cuda13.0.tar.gz
+      newNaming = lib.versionAtLeast finalAttrs.version "0.4.2";
+      name =
+        lib.concatStringsSep "-" [
+          finalAttrs.pname
+          (if newNaming then "linux" else "Linux")
+          stdenvNoCC.hostPlatform.parsed.cpu.name
+          finalAttrs.version
+        ]
+        + (if newNaming then "_" else "-")
+        + "cuda${cudaVersion}";
     in
     lib.mapNullable (
       hash:
@@ -67,7 +73,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   installPhase =
     let
       extraTarFlags = toString (
-        # Starting with 0.4.0, the archive wraps its content in a top-level `libmathdx-linux-<arch>` directory
+        # Starting with 0.4.0, the archive wraps its content in a single top-level directory
         lib.optionals (lib.versionAtLeast finalAttrs.version "0.4.0") [
           "--strip-components=1"
         ]
