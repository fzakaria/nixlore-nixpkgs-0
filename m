From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/99] cudaPackages: remove module system evaluation
Date: Thu, 28 Aug 2025 00:23:33 +0000
Message-ID: <437723.patch.e0f1a5321e15@nixpkgs.nixlore.dev>
In-Reply-To: <437723@nixpkgs.nixlore.dev>
References: <437723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437723/commits/e0f1a5321e15d010368b4237e74e020840942dd7
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Connor Baker <ConnorBaker01@gmail.com>
---
 .../cuda-modules/modules/README.md            | 56 -----------------
 .../cuda-modules/modules/cuda/default.nix     |  4 --
 .../cuda-modules/modules/cudnn/default.nix    | 12 ----
 .../modules/cusparselt/default.nix            |  4 --
 .../cuda-modules/modules/cutensor/default.nix |  4 --
 .../cuda-modules/modules/default.nix          | 11 ----
 .../cuda-modules/modules/generic/default.nix  |  7 ---
 .../modules/generic/manifests/default.nix     |  7 ---
 .../generic/manifests/feature/manifest.nix    | 10 ----
 .../generic/manifests/feature/outputs.nix     | 60 -------------------
 .../generic/manifests/feature/package.nix     | 10 ----
 .../generic/manifests/feature/release.nix     | 10 ----
 .../generic/manifests/redistrib/manifest.nix  | 33 ----------
 .../generic/manifests/redistrib/package.nix   | 32 ----------
 .../generic/manifests/redistrib/release.nix   | 36 -----------
 .../modules/generic/releases/default.nix      | 45 --------------
 .../modules/generic/types/default.nix         | 39 ------------
 .../cuda-modules/modules/tensorrt/default.nix | 16 -----
 18 files changed, 396 deletions(-)
 delete mode 100644 pkgs/development/cuda-modules/modules/README.md
 delete mode 100644 pkgs/development/cuda-modules/modules/cuda/default.nix
 delete mode 100644 pkgs/development/cuda-modules/modules/cudnn/default.nix
 delete mode 100644 pkgs/development/cuda-modules/modules/cusparselt/default.nix
 delete mode 100644 pkgs/development/cuda-modules/modules/cutensor/default.nix
 delete mode 100644 pkgs/development/cuda-modules/modules/default.nix
 delete mode 100644 pkgs/development/cuda-modules/modules/generic/default.nix
 delete mode 100644 pkgs/development/cuda-modules/modules/generic/manifests/default.nix
 delete mode 100644 pkgs/development/cuda-modules/modules/generic/manifests/feature/manifest.nix
 delete mode 100644 pkgs/development/cuda-modules/modules/generic/manifests/feature/outputs.nix
 delete mode 100644 pkgs/development/cuda-modules/modules/generic/manifests/feature/package.nix
 delete mode 100644 pkgs/development/cuda-modules/modules/generic/manifests/feature/release.nix
 delete mode 100644 pkgs/development/cuda-modules/modules/generic/manifests/redistrib/manifest.nix
 delete mode 100644 pkgs/development/cuda-modules/modules/generic/manifests/redistrib/package.nix
 delete mode 100644 pkgs/development/cuda-modules/modules/generic/manifests/redistrib/release.nix
 delete mode 100644 pkgs/development/cuda-modules/modules/generic/releases/default.nix
 delete mode 100644 pkgs/development/cuda-modules/modules/generic/types/default.nix
 delete mode 100644 pkgs/development/cuda-modules/modules/tensorrt/default.nix

diff --git a/pkgs/development/cuda-modules/modules/README.md b/pkgs/development/cuda-modules/modules/README.md
deleted file mode 100644
index ab56463eea59..000000000000
--- a/pkgs/development/cuda-modules/modules/README.md
+++ /dev/null
@@ -1,56 +0,0 @@
-# Modules
-
-Modules as they are used in `modules` exist primarily to check the shape and
-content of CUDA redistributable and feature manifests. They are ultimately meant
-to reduce the repetitive nature of repackaging CUDA redistributables.
-
-Building most redistributables follows a pattern of a manifest indicating which
-packages are available at a location, their versions, and their hashes. To avoid
-creating builders for each and every derivation, modules serve as a way for us
-to use a single `genericManifestBuilder` to build all redistributables.
-
-## `generic`
-
-The modules in `generic` are reusable components meant to check the shape and
-content of NVIDIA's CUDA redistributable manifests, our feature manifests (which
-are derived from NVIDIA's manifests), or hand-crafted Nix expressions describing
-available packages. They are used by the `genericManifestBuilder` to build CUDA
-redistributables.
-
-Generally, each package which relies on manifests or Nix release expressions
-will create an alias to the relevant generic module. For example, the [module
-for CUDNN](./cudnn/default.nix) aliases the generic module for release
-expressions, while the [module for CUDA redistributables](./cuda/default.nix)
-aliases the generic module for manifests.
-
-Alternatively, additional fields or values may need to be configured to account
-for the particulars of a package. For example, while the release expressions for
-[CUDNN](../cudnn/releases.nix) and [TensorRT](../tensorrt/releases.nix) are very
-close, they differ slightly in the fields they have. The [module for
-CUDNN](./cudnn/default.nix) is able to use the generic module for
-release expressions, while the [module for
-TensorRT](./tensorrt/default.nix) must add additional fields to the
-generic module.
-
-### `manifests`
-
-The modules in `generic/manifests` define the structure of NVIDIA's CUDA
-redistributable manifests and our feature manifests.
-
-NVIDIA's redistributable manifests are retrieved from their web server, while
-the feature manifests are produced by
-[`cuda-redist-find-features`](https://github.com/connorbaker/cuda-redist-find-features).
-
-### `releases`
-
-The modules in `generic/releases` define the structure of our hand-crafted Nix
-expressions containing information necessary to download and repackage CUDA
-redistributables. These expressions are created when NVIDIA-provided manifests
-are unavailable or otherwise unusable. For example, though CUDNN has manifests,
-a bug in NVIDIA's CI/CD causes manifests for different versions of CUDA to use
-the same name, which leads to the manifests overwriting each other.
-
-### `types`
-
-The modules in `generic/types` define reusable types used in both
-`generic/manifests` and `generic/releases`.
diff --git a/pkgs/development/cuda-modules/modules/cuda/default.nix b/pkgs/development/cuda-modules/modules/cuda/default.nix
deleted file mode 100644
index 2ff6c885623d..000000000000
--- a/pkgs/development/cuda-modules/modules/cuda/default.nix
+++ /dev/null
@@ -1,4 +0,0 @@
-{ options, ... }:
-{
-  options.cuda.manifests = options.generic.manifests;
-}
diff --git a/pkgs/development/cuda-modules/modules/cudnn/default.nix b/pkgs/development/cuda-modules/modules/cudnn/default.nix
deleted file mode 100644
index 36a9a26bda52..000000000000
--- a/pkgs/development/cuda-modules/modules/cudnn/default.nix
+++ /dev/null
@@ -1,12 +0,0 @@
-{ options, ... }:
-{
-  options.cudnn.releases = options.generic.releases;
-  # TODO(@connorbaker): Figure out how to add additional options to the
-  # to the generic release.
-  # {
-  #   url = options.mkOption {
-  #     description = "URL to download the tarball from";
-  #     type = types.str;
-  #   };
-  # }
-}
diff --git a/pkgs/development/cuda-modules/modules/cusparselt/default.nix b/pkgs/development/cuda-modules/modules/cusparselt/default.nix
deleted file mode 100644
index 745bad811c05..000000000000
--- a/pkgs/development/cuda-modules/modules/cusparselt/default.nix
+++ /dev/null
@@ -1,4 +0,0 @@
-{ options, ... }:
-{
-  options.cusparselt.manifests = options.generic.manifests;
-}
diff --git a/pkgs/development/cuda-modules/modules/cutensor/default.nix b/pkgs/development/cuda-modules/modules/cutensor/default.nix
deleted file mode 100644
index e3eb5383669b..000000000000
--- a/pkgs/development/cuda-modules/modules/cutensor/default.nix
+++ /dev/null
@@ -1,4 +0,0 @@
-{ options, ... }:
-{
-  options.cutensor.manifests = options.generic.manifests;
-}
diff --git a/pkgs/development/cuda-modules/modules/default.nix b/pkgs/development/cuda-modules/modules/default.nix
deleted file mode 100644
index a173d1cae360..000000000000
--- a/pkgs/development/cuda-modules/modules/default.nix
+++ /dev/null
@@ -1,11 +0,0 @@
-{
-  imports = [
-    ./generic
-    # Always after generic
-    ./cuda
-    ./cudnn
-    ./cusparselt
-    ./cutensor
-    ./tensorrt
-  ];
-}
diff --git a/pkgs/development/cuda-modules/modules/generic/default.nix b/pkgs/development/cuda-modules/modules/generic/default.nix
deleted file mode 100644
index b68aa614f240..000000000000
--- a/pkgs/development/cuda-modules/modules/generic/default.nix
+++ /dev/null
@@ -1,7 +0,0 @@
-{
-  imports = [
-    ./types
-    ./manifests
-    ./releases
-  ];
-}
diff --git a/pkgs/development/cuda-modules/modules/generic/manifests/default.nix b/pkgs/development/cuda-modules/modules/generic/manifests/default.nix
deleted file mode 100644
index c30589af6219..000000000000
--- a/pkgs/development/cuda-modules/modules/generic/manifests/default.nix
+++ /dev/null
@@ -1,7 +0,0 @@
-{ lib, config, ... }:
-{
-  options.generic.manifests = {
-    feature = import ./feature/manifest.nix { inherit lib config; };
-    redistrib = import ./redistrib/manifest.nix { inherit lib; };
-  };
-}
diff --git a/pkgs/development/cuda-modules/modules/generic/manifests/feature/manifest.nix b/pkgs/development/cuda-modules/modules/generic/manifests/feature/manifest.nix
deleted file mode 100644
index 2c874b5e4c25..000000000000
--- a/pkgs/development/cuda-modules/modules/generic/manifests/feature/manifest.nix
+++ /dev/null
@@ -1,10 +0,0 @@
-{ lib, config, ... }:
-let
-  inherit (lib) options trivial types;
-  Release = import ./release.nix { inherit lib config; };
-in
-options.mkOption {
-  description = "Feature manifest is an attribute set which includes a mapping from package name to release";
-  example = trivial.importJSON ../../../../cuda/manifests/feature_11.8.0.json;
-  type = types.attrsOf Release.type;
-}
diff --git a/pkgs/development/cuda-modules/modules/generic/manifests/feature/outputs.nix b/pkgs/development/cuda-modules/modules/generic/manifests/feature/outputs.nix
deleted file mode 100644
index 961f0b968685..000000000000
--- a/pkgs/development/cuda-modules/modules/generic/manifests/feature/outputs.nix
+++ /dev/null
@@ -1,60 +0,0 @@
-{ lib, ... }:
-let
-  inherit (lib) options types;
-in
-# https://github.com/ConnorBaker/cuda-redist-find-features/blob/603407bea2fab47f2dfcd88431122a505af95b42/cuda_redist_find_features/manifest/feature/package/package.py
-options.mkOption {
-  description = "Set of outputs that a package can provide";
-  example = {
-    bin = true;
-    dev = true;
-    doc = false;
-    lib = false;
-    sample = false;
-    static = false;
-  };
-  type = types.submodule {
-    options = {
-      bin = options.mkOption {
-        description = "`bin` output requires that we have a non-empty `bin` directory containing at least one file with the executable bit set";
-        type = types.bool;
-      };
-      dev = options.mkOption {
-        description = ''
-          A `dev` output requires that we have at least one of the following non-empty directories:
-
-          - `include`
-          - `lib/pkgconfig`
-          - `share/pkgconfig`
-          - `lib/cmake`
-          - `share/aclocal`
-        '';
-        type = types.bool;
-      };
-      doc = options.mkOption {
-        description = ''
-          A `doc` output requires that we have at least one of the following non-empty directories:
-
-          - `share/info`
-          - `share/doc`
-          - `share/gtk-doc`
-          - `share/devhelp`
-          - `share/man`
-        '';
-        type = types.bool;
-      };
-      lib = options.mkOption {
-        description = "`lib` output requires that we have a non-empty lib directory containing at least one shared library";
-        type = types.bool;
-      };
-      sample = options.mkOption {
-        description = "`sample` output requires that we have a non-empty `samples` directory";
-        type = types.bool;
-      };
-      static = options.mkOption {
-        description = "`static` output requires that we have a non-empty lib directory containing at least one static library";
-        type = types.bool;
-      };
-    };
-  };
-}
diff --git a/pkgs/development/cuda-modules/modules/generic/manifests/feature/package.nix b/pkgs/development/cuda-modules/modules/generic/manifests/feature/package.nix
deleted file mode 100644
index 2563598a7829..000000000000
--- a/pkgs/development/cuda-modules/modules/generic/manifests/feature/package.nix
+++ /dev/null
@@ -1,10 +0,0 @@
-{ lib, ... }:
-let
-  inherit (lib) options types;
-  Outputs = import ./outputs.nix { inherit lib; };
-in
-options.mkOption {
-  description = "Package in the manifest";
-  example = (import ./release.nix { inherit lib; }).linux-x86_64;
-  type = types.submodule { options.outputs = Outputs; };
-}
diff --git a/pkgs/development/cuda-modules/modules/generic/manifests/feature/release.nix b/pkgs/development/cuda-modules/modules/generic/manifests/feature/release.nix
deleted file mode 100644
index 6754ae56e0b0..000000000000
--- a/pkgs/development/cuda-modules/modules/generic/manifests/feature/release.nix
+++ /dev/null
@@ -1,10 +0,0 @@
-{ lib, config, ... }:
-let
-  inherit (lib) options types;
-  Package = import ./package.nix { inherit lib config; };
-in
-options.mkOption {
-  description = "Release is an attribute set which includes a mapping from platform to package";
-  example = (import ./manifest.nix { inherit lib; }).cuda_cccl;
-  type = types.attrsOf Package.type;
-}
diff --git a/pkgs/development/cuda-modules/modules/generic/manifests/redistrib/manifest.nix b/pkgs/development/cuda-modules/modules/generic/manifests/redistrib/manifest.nix
deleted file mode 100644
index ec8cba3c7858..000000000000
--- a/pkgs/development/cuda-modules/modules/generic/manifests/redistrib/manifest.nix
+++ /dev/null
@@ -1,33 +0,0 @@
-{ lib, ... }:
-let
-  inherit (lib) options trivial types;
-  Release = import ./release.nix { inherit lib; };
-in
-options.mkOption {
-  description = "Redistributable manifest is an attribute set which includes a mapping from package name to release";
-  example = trivial.importJSON ../../../../cuda/manifests/redistrib_11.8.0.json;
-  type = types.submodule {
-    # Allow any attribute name as these will be the package names
-    freeformType = types.attrsOf Release.type;
-    options = {
-      release_date = options.mkOption {
-        description = "Release date of the manifest";
-        type = types.nullOr types.str;
-        default = null;
-        example = "2023-08-29";
-      };
-      release_label = options.mkOption {
-        description = "Release label of the manifest";
-        type = types.nullOr types.str;
-        default = null;
-        example = "12.2.2";
-      };
-      release_product = options.mkOption {
-        example = "cuda";
-        description = "Release product of the manifest";
-        type = types.nullOr types.str;
-        default = null;
-      };
-    };
-  };
-}
diff --git a/pkgs/development/cuda-modules/modules/generic/manifests/redistrib/package.nix b/pkgs/development/cuda-modules/modules/generic/manifests/redistrib/package.nix
deleted file mode 100644
index bf3bd478a123..000000000000
--- a/pkgs/development/cuda-modules/modules/generic/manifests/redistrib/package.nix
+++ /dev/null
@@ -1,32 +0,0 @@
-{ lib, ... }:
-let
-  inherit (lib) options types;
-in
-options.mkOption {
-  description = "Package in the manifest";
-  example = (import ./release.nix { inherit lib; }).linux-x86_64;
-  type = types.submodule {
-    options = {
-      relative_path = options.mkOption {
-        description = "Relative path to the package";
-        example = "cuda_cccl/linux-x86_64/cuda_cccl-linux-x86_64-11.5.62-archive.tar.xz";
-        type = types.str;
-      };
-      sha256 = options.mkOption {
-        description = "Sha256 hash of the package";
-        example = "bbe633d6603d5a96a214dcb9f3f6f6fd2fa04d62e53694af97ae0c7afe0121b0";
-        type = types.str;
-      };
-      md5 = options.mkOption {
-        description = "Md5 hash of the package";
-        example = "e5deef4f6cb71f14aac5be5d5745dafe";
-        type = types.str;
-      };
-      size = options.mkOption {
-        description = "Size of the package as a string";
-        type = types.str;
-        example = "960968";
-      };
-    };
-  };
-}
diff --git a/pkgs/development/cuda-modules/modules/generic/manifests/redistrib/release.nix b/pkgs/development/cuda-modules/modules/generic/manifests/redistrib/release.nix
deleted file mode 100644
index 0165ecbb08bc..000000000000
--- a/pkgs/development/cuda-modules/modules/generic/manifests/redistrib/release.nix
+++ /dev/null
@@ -1,36 +0,0 @@
-{ lib, ... }:
-let
-  inherit (lib) options types;
-  Package = import ./package.nix { inherit lib; };
-in
-options.mkOption {
-  description = "Release is an attribute set which includes a mapping from platform to package";
-  example = (import ./manifest.nix { inherit lib; }).cuda_cccl;
-  type = types.submodule {
-    # Allow any attribute name as these will be the platform names
-    freeformType = types.attrsOf Package.type;
-    options = {
-      name = options.mkOption {
-        description = "Full name of the package";
-        example = "CXX Core Compute Libraries";
-        type = types.str;
-      };
-      license = options.mkOption {
-        description = "License of the package";
-        example = "CUDA Toolkit";
-        type = types.str;
-      };
-      license_path = options.mkOption {
-        description = "Path to the license of the package";
-        example = "cuda_cccl/LICENSE.txt";
-        default = null;
-        type = types.nullOr types.str;
-      };
-      version = options.mkOption {
-        description = "Version of the package";
-        example = "11.5.62";
-        type = types.str;
-      };
-    };
-  };
-}
diff --git a/pkgs/development/cuda-modules/modules/generic/releases/default.nix b/pkgs/development/cuda-modules/modules/generic/releases/default.nix
deleted file mode 100644
index 87985ef08134..000000000000
--- a/pkgs/development/cuda-modules/modules/generic/releases/default.nix
+++ /dev/null
@@ -1,45 +0,0 @@
-{ lib, config, ... }:
-let
-  inherit (config.generic.types) majorMinorVersion majorMinorPatchBuildVersion;
-  inherit (lib) options types;
-in
-{
-  options.generic.releases = options.mkOption {
-    description = "Collection of packages targeting different platforms";
-    type =
-      let
-        Package = options.mkOption {
-          description = "Package for a specific platform";
-          example = {
-            version = "8.0.3.4";
-            minCudaVersion = "10.2";
-            maxCudaVersion = "10.2";
-            hash = "sha256-LxcXgwe1OCRfwDsEsNLIkeNsOcx3KuF5Sj+g2dY6WD0=";
-          };
-          type = types.submodule {
-            # TODO(@connorbaker): Figure out how to extend option sets.
-            freeformType = types.attrsOf types.anything;
-            options = {
-              version = options.mkOption {
-                description = "Version of the package";
-                type = majorMinorPatchBuildVersion;
-              };
-              minCudaVersion = options.mkOption {
-                description = "Minimum CUDA version supported";
-                type = majorMinorVersion;
-              };
-              maxCudaVersion = options.mkOption {
-                description = "Maximum CUDA version supported";
-                type = majorMinorVersion;
-              };
-              hash = options.mkOption {
-                description = "Hash of the tarball";
-                type = types.str;
-              };
-            };
-          };
-        };
-      in
-      types.attrsOf (types.listOf Package.type);
-  };
-}
diff --git a/pkgs/development/cuda-modules/modules/generic/types/default.nix b/pkgs/development/cuda-modules/modules/generic/types/default.nix
deleted file mode 100644
index 31e0a4403e81..000000000000
--- a/pkgs/development/cuda-modules/modules/generic/types/default.nix
+++ /dev/null
@@ -1,39 +0,0 @@
-{ lib, ... }:
-let
-  inherit (lib) options types;
-in
-{
-  options.generic.types = options.mkOption {
-    type = types.attrsOf types.optionType;
-    default = { };
-    description = "Set of generic types";
-  };
-  config.generic.types = {
-    cudaArch = types.strMatching "^sm_[[:digit:]]+[a-z]?$" // {
-      name = "cudaArch";
-      description = "CUDA architecture name";
-    };
-    # https://github.com/ConnorBaker/cuda-redist-find-features/blob/c841980e146f8664bbcd0ba1399e486b7910617b/cuda_redist_find_features/types/_lib_so_name.py
-    libSoName = types.strMatching ".*\\.so(\\.[[:digit:]]+)*$" // {
-      name = "libSoName";
-      description = "Name of a shared object file";
-    };
-
-    majorMinorVersion = types.strMatching "^([[:digit:]]+)\\.([[:digit:]]+)$" // {
-      name = "majorMinorVersion";
-      description = "Version number with a major and minor component";
-    };
-
-    majorMinorPatchVersion = types.strMatching "^([[:digit:]]+)\\.([[:digit:]]+)\\.([[:digit:]]+)$" // {
-      name = "majorMinorPatchVersion";
-      description = "Version number with a major, minor, and patch component";
-    };
-
-    majorMinorPatchBuildVersion =
-      types.strMatching "^([[:digit:]]+)\\.([[:digit:]]+)\\.([[:digit:]]+)\\.([[:digit:]]+)$"
-      // {
-        name = "majorMinorPatchBuildVersion";
-        description = "Version number with a major, minor, patch, and build component";
-      };
-  };
-}
diff --git a/pkgs/development/cuda-modules/modules/tensorrt/default.nix b/pkgs/development/cuda-modules/modules/tensorrt/default.nix
deleted file mode 100644
index a214a26e434b..000000000000
--- a/pkgs/development/cuda-modules/modules/tensorrt/default.nix
+++ /dev/null
@@ -1,16 +0,0 @@
-{ options, ... }:
-{
-  options.tensorrt.releases = options.generic.releases;
-  # TODO(@connorbaker): Figure out how to add additional options to the
-  # to the generic release.
-  # {
-  #   cudnnVersion = lib.options.mkOption {
-  #     description = "CUDNN version supported";
-  #     type = types.nullOr majorMinorVersion;
-  #   };
-  #   filename = lib.options.mkOption {
-  #     description = "Tarball name";
-  #     type = types.str;
-  #   };
-  # }
-}
