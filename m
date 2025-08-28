From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 81/99] cudaPackages.buildRedist: unpacking sources shouldn't depend on backendStdenv
Date: Thu, 28 Aug 2025 00:24:41 +0000
Message-ID: <437723.patch.04512dc6909d@nixpkgs.nixlore.dev>
In-Reply-To: <437723@nixpkgs.nixlore.dev>
References: <437723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437723/commits/04512dc6909d96297b01da5c923b2101cad49710
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Connor Baker <ConnorBaker01@gmail.com>
---
 pkgs/development/cuda-modules/buildRedist/default.nix | 4 ++--
 pkgs/development/cuda-modules/default.nix             | 2 +-
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/cuda-modules/buildRedist/default.nix b/pkgs/development/cuda-modules/buildRedist/default.nix
index a1aa5645bce4..0317d85c9b22 100644
--- a/pkgs/development/cuda-modules/buildRedist/default.nix
+++ b/pkgs/development/cuda-modules/buildRedist/default.nix
@@ -11,13 +11,13 @@
   cudaMajorVersion,
   cudaNamePrefix,
   fetchurl,
-  flags,
   lib,
   manifests,
   markForCudatoolkitRootHook,
   setupCudaHook,
   srcOnly,
   stdenv,
+  stdenvNoCC,
 }:
 let
   inherit (backendStdenv) hostRedistSystem;
@@ -244,7 +244,7 @@ extendMkDerivation {
         srcOnly {
           __structuredAttrs = true;
           strictDeps = true;
-          stdenv = backendStdenv;
+          stdenv = stdenvNoCC;
           inherit (finalAttrs) pname version;
           src = fetchurl {
             url = mkRedistUrl finalAttrs.passthru.redistName relative_path;
diff --git a/pkgs/development/cuda-modules/default.nix b/pkgs/development/cuda-modules/default.nix
index 48ddae3692de..5190dcecdb4c 100644
--- a/pkgs/development/cuda-modules/default.nix
+++ b/pkgs/development/cuda-modules/default.nix
@@ -105,6 +105,7 @@ let
           lib
           srcOnly
           stdenv
+          stdenvNoCC
           ;
         inherit (finalCudaPackages)
           autoAddCudaCompatRunpath
@@ -112,7 +113,6 @@ let
           cudaMajorMinorVersion
           cudaMajorVersion
           cudaNamePrefix
-          flags
           manifests
           markForCudatoolkitRootHook
           setupCudaHook
