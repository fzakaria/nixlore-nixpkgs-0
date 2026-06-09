From: "Elliot Berman" <eberman@anduril.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] cudaPackages.buildRedist: allow zstd compressed tarballs
Date: Tue, 09 Jun 2026 15:16:40 +0000
Message-ID: <529978.patch.0c4b49781873@nixpkgs.nixlore.dev>
In-Reply-To: <529978@nixpkgs.nixlore.dev>
References: <529978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529978/commits/0c4b49781873ccd364fc25b8a720f5d76c75d12f
X-GitHub-Login: elliotberman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If the tar is a zstd-compressed, we need to add zstd to
nativeBuildInputs to unpack the source. TensorRT 11.0.0 has switched to
.tar.zst for their redistributables.
---
 pkgs/development/cuda-modules/buildRedist/default.nix | 2 ++
 pkgs/development/cuda-modules/default.nix             | 1 +
 2 files changed, 3 insertions(+)

diff --git a/pkgs/development/cuda-modules/buildRedist/default.nix b/pkgs/development/cuda-modules/buildRedist/default.nix
index e04ca914ad9d..c6c31d883824 100644
--- a/pkgs/development/cuda-modules/buildRedist/default.nix
+++ b/pkgs/development/cuda-modules/buildRedist/default.nix
@@ -17,6 +17,7 @@
   srcOnly,
   stdenv,
   stdenvNoCC,
+  zstd,
 }:
 let
   inherit (backendStdenv) hostRedistSystem;
@@ -256,6 +257,7 @@ extendMkDerivation {
             url = mkRedistUrl finalAttrs.passthru.redistName relative_path;
             inherit sha256;
           };
+          nativeBuildInputs = lib.optional (lib.hasSuffix ".zst" relative_path) zstd;
         }
       ) (getPreferredRelease finalAttrs.passthru.supportedReleases);
 
diff --git a/pkgs/development/cuda-modules/default.nix b/pkgs/development/cuda-modules/default.nix
index 734075a502f2..2acd56edef5f 100644
--- a/pkgs/development/cuda-modules/default.nix
+++ b/pkgs/development/cuda-modules/default.nix
@@ -141,6 +141,7 @@ let
           srcOnly
           stdenv
           stdenvNoCC
+          zstd
           ;
         inherit (finalCudaPackages)
           autoAddCudaCompatRunpath
