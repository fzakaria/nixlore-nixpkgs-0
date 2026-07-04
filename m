From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.nvidia-cutlass-dsl: 4.6.0.dev0 -> 4.7.0
Date: Sat, 04 Jul 2026 13:25:12 +0000
Message-ID: <538374.patch.6b0e589bf992@nixpkgs.nixlore.dev>
In-Reply-To: <538374@nixpkgs.nixlore.dev>
References: <538374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538374/commits/6b0e589bf992e89b2720bccb877ec5a26e3b14a6
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Claude Opus 5 (1M context) <noreply@anthropic.com>
Claude-Session: https://claude.ai/code/session_01EjRKAtU24FqsbHxwKnZ6En
---
 .../nvidia-cutlass-dsl-libs-base/default.nix  | 161 +++++++++++++-----
 .../nvidia-cutlass-dsl-libs-base/prefetch.sh  |  30 +++-
 .../nvidia-cutlass-dsl/default.nix            |   8 +-
 3 files changed, 153 insertions(+), 46 deletions(-)

diff --git a/pkgs/development/python-modules/nvidia-cutlass-dsl-libs-base/default.nix b/pkgs/development/python-modules/nvidia-cutlass-dsl-libs-base/default.nix
index e4982f399263..ef3ce5cc8f60 100644
--- a/pkgs/development/python-modules/nvidia-cutlass-dsl-libs-base/default.nix
+++ b/pkgs/development/python-modules/nvidia-cutlass-dsl-libs-base/default.nix
@@ -4,10 +4,12 @@
   buildPythonPackage,
   fetchPypi,
   python,
+  cudaPackages,
 
   # nativeBuildInputs
   autoAddDriverRunpath,
   autoPatchelfHook,
+  unzip,
 
   # dependencies
   cuda-bindings,
@@ -17,52 +19,111 @@
 }:
 
 let
+  version = "4.7.1";
+
+  inherit (stdenv.hostPlatform) system;
+
   platform =
     {
       x86_64-linux = "manylinux_2_28_x86_64";
       aarch64-linux = "manylinux_2_28_aarch64";
     }
-    .${stdenv.hostPlatform.system}
-      or (throw "nvidia-cutlass-dsl-libs-base is not supported on ${stdenv.hostPlatform.system}");
+    .${system} or (throw "nvidia-cutlass-dsl-libs-base is not supported on ${system}");
 
   pyShortVersion = "cp${builtins.replaceStrings [ "." ] [ "" ] python.pythonVersion}";
 
+  # Which CUDA toolkit flavor of the `_cutlass_ir` extension module to ship.
+  ctk = "cu${cudaPackages.cudaMajorVersion}";
+
   hashes = {
-    x86_64-linux = {
-      cp311 = "sha256-IYsM/q+MMYSTNjUDL1icbBkFE/Pv4LIysFtp0LW+XEs=";
-      cp312 = "sha256-oz2DkFz8p6LbIDSi9liUECR1XXXBtQDJOqy+YWTsAwA=";
-      cp313 = "sha256-Gd4Dm7NJa6qAbPIsimi5id2ZihKYR9PYu4MNNLp3fwg=";
-      cp314 = "sha256-Xj3sJ4B7XSQ0eeWX8shGtWC4m4DXfyUmiWOeZzcxPRA=";
+    base = {
+      x86_64-linux = {
+        cp311 = "sha256-Qx42SLhK1KgajTsfp+RFMmy1pSTmT2witNGRp2RVvfk=";
+        cp312 = "sha256-wrZ9rKv8kF5NEyeE/khIZH9AsLl7HN3jzkpIJkJTa4Q=";
+        cp313 = "sha256-YQl8XDVeHkL4Ux79To6tC6Ya4atrC5rPy/LKZls9rlo=";
+        cp314 = "sha256-B3ZQb2ZuHGg0qKkZXvICmXM64BPSNHJoKVZb5dhQmUI=";
+      };
+      aarch64-linux = {
+        cp311 = "sha256-KY5zrQ8bBITkuEOOnarjhzKmytyfQCNHXlsMKGiYWro=";
+        cp312 = "sha256-6GxVpQEKft/AZ2SKdcsp0MW9Z9dSEBaM9Qew0OTRW6c=";
+        cp313 = "sha256-BmWOaR6xBHyDvki6UBv3Py6n7N2MHuX58m21h5COQ+0=";
+        cp314 = "sha256-NhkrTQ9yxPR7Od7yD0/acQWABWF7cgQ5VXB2iCdSSYI=";
+      };
+    };
+    cu12 = {
+      x86_64-linux = {
+        cp311 = "sha256-83/L2UqtZrAW3OpIPbUN2w/Kq3EwxTjfIO8p3e64uoU=";
+        cp312 = "sha256-yKD5OhzeQUBGlrMZTdH1icbzp7QmvKvpeEX4/pb5SfU=";
+        cp313 = "sha256-s0qTPN4eXPLfHzz9eO+9VITqM90Ml74gHAV+For3nBA=";
+        cp314 = "sha256-BvU99K2hQEO0WZk6bcRp0FBa2aFE0QG19ARhpYqOgOM=";
+      };
+      aarch64-linux = {
+        cp311 = "sha256-SdVW8r4YjXWBD6jFR60V26QGhROKwn1UQYRBgqxJVak=";
+        cp312 = "sha256-9Xo5VcF7fc1UcqpHxGUT5fORThMl/DCK/KG5BjqPiXs=";
+        cp313 = "sha256-d2hKhhkRlbLW619wiLub8l5F21jOtEqcAv+weHu5X7k=";
+        cp314 = "sha256-03CLeLm3DcGynJpIpwMNFKGowXtS8/LQiNs9c8YDvsg=";
+      };
     };
-    aarch64-linux = {
-      cp311 = "sha256-0I/rlCm9hyAi0B/XkKapze1XoU9OorJSXtYu5KMvX38=";
-      cp312 = "sha256-l2g+5iMexXxPe/0s5TFx1/o4Bc+PMH3dI47XVwdEbNs=";
-      cp313 = "sha256-/ikvI1LniluT91AYEaA199iUX8GYZCawvozueoy7Lh8=";
-      cp314 = "sha256-M/2vaRZTr0UgbH5BFK1T6/8mCxqDdAHlSXdc2dDMJo8=";
+    cu13 = {
+      x86_64-linux = {
+        cp311 = "sha256-gT7hn4yLbTkoSiSumd2am0lrM8mScLLPlUjnn0kXhAU=";
+        cp312 = "sha256-IMFOFhJcuONryZR6nwpXpmD0RlE2Uze5EchKveSWf18=";
+        cp313 = "sha256-L4b+jRp+9RC4U6OADL8yRAGhL9x3DMz0rF4gqdDH0b0=";
+        cp314 = "sha256-Z9NjqWA869uEdpi8b8GLwUupT1wPRcILETijFuBox74=";
+      };
+      aarch64-linux = {
+        cp311 = "sha256-eq9DgKM4rjbFNRL2a4lHDebuHwTzgWOonNJebe6S/oc=";
+        cp312 = "sha256-5nW/BNxskffE1VQGmbegMfK4tEzSaHsywgiS8RL34Nk=";
+        cp313 = "sha256-odI870RnXmOCXD9ddz57QiiALKFV6rYcC8XlUcrzWtI=";
+        cp314 = "sha256-QlZ2czwaF1Hl/U/E3dTsb75nYNYxzhLtKH3WPPjDZG4=";
+      };
     };
+    core = "sha256-xlZiq8mrGP2ZfFdUeJVzaSjlWfRiS74qoaqRQY6gFMo=";
+  };
+
+  fetchLibsWheel =
+    flavor:
+    fetchPypi {
+      pname = "nvidia_cutlass_dsl_libs_${flavor}";
+      inherit version platform;
+      format = "wheel";
+      dist = pyShortVersion;
+      python = pyShortVersion;
+      abi = pyShortVersion;
+      hash =
+        hashes.${flavor}.${system}.${pyShortVersion}
+          or (throw "No ${flavor} hash specified for '${system}.${pyShortVersion}'");
+    };
+
+  # Pure-Python `cutlass` sources. They unpack into the very same
+  # `nvidia_cutlass_dsl/dsl_packages/cutlass` directory as the wheels above, so all of them have to
+  # end up in a single prefix.
+  coreWheel = fetchPypi {
+    pname = "nvidia_cutlass_dsl_libs_core";
+    inherit version;
+    format = "wheel";
+    python = "py3";
+    dist = "py3";
+    hash = "sha256-xlZiq8mrGP2ZfFdUeJVzaSjlWfRiS74qoaqRQY6gFMo=";
   };
 in
-buildPythonPackage (finalAttrs: {
+buildPythonPackage {
   pname = "nvidia-cutlass-dsl-libs-base";
-  version = "4.6.0.dev0";
+  inherit version;
   format = "wheel";
+  __structuredAttrs = true;
 
-  src = fetchPypi {
-    pname = "nvidia_cutlass_dsl_libs_base";
-    inherit (finalAttrs) version;
-    format = "wheel";
-    inherit platform;
-    dist = pyShortVersion;
-    python = pyShortVersion;
-    abi = pyShortVersion;
-    hash =
-      hashes.${stdenv.hostPlatform.system}.${pyShortVersion}
-        or (throw "No hash specified for '${stdenv.hostPlatform.system}.${pyShortVersion}'");
-  };
+  src = fetchLibsWheel "base";
 
   pythonRemoveDeps = [
     # Only cuda-bindings is needed
     "cuda-python"
+
+    # just a wrapper for cudaPackages.cuda_nvdisasm
+    "nvidia-cuda-nvdisasm"
+
+    # Bundled below
+    "nvidia-cutlass-dsl-libs-core"
   ];
   pythonRelaxDeps = [
     "protobuf"
@@ -77,6 +138,7 @@ buildPythonPackage (finalAttrs: {
   nativeBuildInputs = [
     autoAddDriverRunpath
     autoPatchelfHook
+    unzip
   ];
 
   autoPatchelfIgnoreMissingDeps = [
@@ -86,18 +148,37 @@ buildPythonPackage (finalAttrs: {
     "libcuda.so.1"
   ];
 
-  # This wheel ships the `cutlass` module nested under `nvidia_cutlass_dsl/python_packages/`,
-  # exposed at the top level via `nvidia_cutlass_dsl.pth`.
-  # Python only processes `.pth` files in directories registered as site dirs by `site.py`, not in
-  # PYTHONPATH entries.
-  # In nixpkgs, `buildPythonPackage` propagates dependencies via PYTHONPATH
-  # (see python's setup-hook), so any downstream consumer (e.g. flash-attn) would not see the
-  # `cutlass` module.
-  # `withPackages` envs work fine because they merge everything into a real site dir.
-  # Symlinking `cutlass` to the site-packages root makes it importable in both modes.
-  postFixup = ''
-    ln -s nvidia_cutlass_dsl/python_packages/cutlass $out/${python.sitePackages}/cutlass
-  '';
+  postInstall =
+    # Merge in the remaining halves of the `cutlass` package: the pure-Python sources and the
+    # CUDA-toolkit-flavored `_cutlass_ir` extension along with its runtime libraries.
+    ''
+      for wheel in ${coreWheel} ${fetchLibsWheel ctk}; do
+        unzip -qq "$wheel" -d "$out/${python.sitePackages}" -x '*.dist-info/*'
+      done
+    ''
+    # `_mlir_libs/__init__.py` locates `libcute_dsl_runtime.so` by walking up to a parent directory
+    # named `nvidia_cutlass_dsl`.
+    # That walk comes up empty when `cutlass` is imported through the top-level symlink created
+    # below, which leaves `CUTE_DSL_LIBS` unset, so point it at the real location instead.
+    + ''
+      substituteInPlace "$out/${python.sitePackages}/nvidia_cutlass_dsl/dsl_packages/cutlass/_mlir/_mlir_libs/__init__.py" \
+        --replace-fail \
+          "    nvidia_root = None" \
+          "    nvidia_root = Path(\"$out/${python.sitePackages}/nvidia_cutlass_dsl\")"
+    ''
+    # The wheels ship `cutlass` and `iket` nested under `nvidia_cutlass_dsl/dsl_packages/`, exposed
+    # at the top level via `nvidia_cutlass_dsl_packages.pth`.
+    # Python only processes `.pth` files in directories registered as site dirs by `site.py`, not in
+    # PYTHONPATH entries.
+    # In nixpkgs, `buildPythonPackage` propagates dependencies via PYTHONPATH (see python's
+    # setup-hook), so any downstream consumer (e.g. flash-attn) would not see the `cutlass` module.
+    # `withPackages` envs work fine because they merge everything into a real site dir.
+    # Symlinking them to the site-packages root makes them importable in both modes.
+    + ''
+      for pkg in "$out/${python.sitePackages}"/nvidia_cutlass_dsl/dsl_packages/*; do
+        ln -s "nvidia_cutlass_dsl/dsl_packages/$(basename "$pkg")" "$out/${python.sitePackages}/"
+      done
+    '';
 
   pythonImportsCheck = [ "cutlass" ];
 
@@ -107,10 +188,10 @@ buildPythonPackage (finalAttrs: {
   meta = {
     description = "Bundled MLIR/CUDA runtime libraries and Python sources for the NVIDIA CUTLASS DSL";
     homepage = "https://github.com/NVIDIA/cutlass";
-    changelog = "https://github.com/NVIDIA/cutlass/blob/v${finalAttrs.version}/CHANGELOG.md";
+    changelog = "https://github.com/NVIDIA/cutlass/blob/v${version}/CHANGELOG.md";
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
     license = lib.licenses.unfreeRedistributable; # NVIDIA Proprietary
     maintainers = with lib.maintainers; [ GaetanLepage ];
     platforms = lib.platforms.linux;
   };
-})
+}
diff --git a/pkgs/development/python-modules/nvidia-cutlass-dsl-libs-base/prefetch.sh b/pkgs/development/python-modules/nvidia-cutlass-dsl-libs-base/prefetch.sh
index ce0200c446c2..4d0093435706 100755
--- a/pkgs/development/python-modules/nvidia-cutlass-dsl-libs-base/prefetch.sh
+++ b/pkgs/development/python-modules/nvidia-cutlass-dsl-libs-base/prefetch.sh
@@ -1,17 +1,24 @@
 #! /usr/bin/env nix-shell
 #! nix-shell -i sh -p jq
 
+# Abort on the first failure: without this, a 404 would silently emit an empty hash.
+set -eu
+
 pname="nvidia-cutlass-dsl-libs-base"
 outfile="${pname}-hashes.nix"
 # Clear file
 rm -f $outfile
 
+# The `base` wheel is the one fetched by the derivation itself, the `cu*` ones are fetched by
+# `fetchLibsWheel` and merged in `postInstall`.
 prefetch() {
   package_attr="python${1}Packages.${pname}"
-  echo "Fetching hash for $package_attr on $2"
+  echo "Fetching $3 hash for $package_attr on $2"
 
   expr="(import <nixpkgs> { system = \"$2\"; }).$package_attr.src.url"
   url=$(NIX_PATH=.. nix-instantiate --eval -E "$expr" | jq -r)
+  # The project name appears both in the directory and in the file name, hence the `g` flag.
+  url=$(echo "$url" | sed "s/nvidia_cutlass_dsl_libs_base/nvidia_cutlass_dsl_libs_$3/g")
 
   sha256=$(nix-prefetch-url "$url")
   hash=$(nix --extra-experimental-features nix-command hash convert --to sri --hash-algo sha256 "$sha256")
@@ -20,10 +27,23 @@ prefetch() {
   echo
 }
 
-for system in "x86_64-linux" "aarch64-linux"; do
-  echo "${system} = {" >>$outfile
-  for python_version in "311" "312" "313" "314"; do
-    prefetch "$python_version" "$system"
+for flavor in "base" "cu12" "cu13"; do
+  echo "${flavor} = {" >>$outfile
+  for system in "x86_64-linux" "aarch64-linux"; do
+    echo "${system} = {" >>$outfile
+    for python_version in "311" "312" "313" "314"; do
+      prefetch "$python_version" "$system" "$flavor"
+    done
+    echo "};" >>$outfile
   done
   echo "};" >>$outfile
 done
+
+# The `core` wheel is pure-Python (`py3-none-any`), so it needs no such matrix.
+echo "Fetching core hash"
+version=$(NIX_PATH=.. nix-instantiate --eval -E \
+  "(import <nixpkgs> { }).python3Packages.${pname}.version" | jq -r)
+sha256=$(nix-prefetch-url \
+  "https://files.pythonhosted.org/packages/py3/n/nvidia_cutlass_dsl_libs_core/nvidia_cutlass_dsl_libs_core-${version}-py3-none-any.whl")
+hash=$(nix --extra-experimental-features nix-command hash convert --to sri --hash-algo sha256 "$sha256")
+echo "core = \"${hash}\";" >>$outfile
diff --git a/pkgs/development/python-modules/nvidia-cutlass-dsl/default.nix b/pkgs/development/python-modules/nvidia-cutlass-dsl/default.nix
index e14bb93f8eab..b2a39d7ff114 100644
--- a/pkgs/development/python-modules/nvidia-cutlass-dsl/default.nix
+++ b/pkgs/development/python-modules/nvidia-cutlass-dsl/default.nix
@@ -11,6 +11,7 @@ buildPythonPackage (finalAttrs: {
   pname = "nvidia-cutlass-dsl";
   inherit (nvidia-cutlass-dsl-libs-base) version;
   format = "wheel";
+  __structuredAttrs = true;
 
   # Universal metadata-only wheel that just pulls in `nvidia-cutlass-dsl-libs-base`
   # (which actually ships the Python code and the bundled MLIR/CUDA runtime libs).
@@ -20,9 +21,14 @@ buildPythonPackage (finalAttrs: {
     format = "wheel";
     python = "py3";
     dist = "py3";
-    hash = "sha256-mN/UD6vGwNthDu6upAPwu54q7AvGma4M30dfpKVHEMo=";
+    hash = "sha256-dlhQx0hooLWgL++/wbOAhCtk5fehyLFlXjIqOxTAFyY=";
   };
 
+  pythonRemoveDeps = [
+    # Bundled in nvidia-cutlass-dsl-libs-base
+    "nvidia-cutlass-dsl-libs-cu12"
+    "nvidia-cutlass-dsl-libs-cu13"
+  ];
   dependencies = [
     nvidia-cutlass-dsl-libs-base
   ];
