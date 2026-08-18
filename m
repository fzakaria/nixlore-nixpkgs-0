From: "eymeric" <hatchchien@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] guitarmidi-lv2: init at 3.1
Date: Tue, 18 Aug 2026 14:35:57 +0000
Message-ID: <553949.patch.02505c2d1d97@nixpkgs.nixlore.dev>
In-Reply-To: <553949@nixpkgs.nixlore.dev>
References: <553949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553949/commits/02505c2d1d97079479e166a167393bb3d09296fa
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gu/guitarmidi-lv2/package.nix | 228 +++++++++++++++++++++
 pkgs/by-name/gu/guitarmidi-lv2/update.py   | 223 ++++++++++++++++++++
 pkgs/by-name/gu/guitarmidi-lv2/update.sh   |   7 +
 3 files changed, 458 insertions(+)
 create mode 100644 pkgs/by-name/gu/guitarmidi-lv2/package.nix
 create mode 100755 pkgs/by-name/gu/guitarmidi-lv2/update.py
 create mode 100755 pkgs/by-name/gu/guitarmidi-lv2/update.sh

diff --git a/pkgs/by-name/gu/guitarmidi-lv2/package.nix b/pkgs/by-name/gu/guitarmidi-lv2/package.nix
new file mode 100644
index 000000000000..ed9ad1502e4e
--- /dev/null
+++ b/pkgs/by-name/gu/guitarmidi-lv2/package.nix
@@ -0,0 +1,228 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  fetchFromGitLab,
+  fetchzip,
+  cmake,
+  pkg-config,
+  python3,
+  zita-resampler,
+  lv2,
+  libx11,
+  cairo,
+  buildPackages,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "guitarmidi-lv2";
+  version = "3.1";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "geraldmwangi";
+    repo = "GuitarMidi-LV2";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-6QPQHFNAh7rn8bzFnQB9vo2fpcigLrYaOGsEd/jRjoY=";
+  };
+
+  # Pinned TensorFlow commit required by GuitarMidi-LV2 v3.1
+  tensorflow-src = fetchFromGitHub {
+    owner = "tensorflow";
+    repo = "tensorflow";
+    rev = "a481b10260dfdf833a1b16007eead49c1d7febf3";
+    hash = "sha256-Hs3g80wSHex1ejz7H8eu6MJMzwthx58sPGDh/dG66FQ=";
+  };
+
+  # Source: tensorflow/lite/tools/cmake/modules/abseil-cpp.cmake
+  abseil-cpp-src = fetchFromGitHub {
+    owner = "abseil";
+    repo = "abseil-cpp";
+    rev = "d38452e1ee03523a208362186fd42248ff2609f6";
+    hash = "sha256-SCQDORhmJmTb0CYm15zjEa7dkwc+lpW2s1d4DsMRovI=";
+  };
+
+  # Source: tensorflow/lite/tools/cmake/modules/eigen.cmake
+  eigen-src = fetchFromGitLab {
+    owner = "libeigen";
+    repo = "eigen";
+    rev = "dcbaf2d608f306450f1e74949eb87e9a22a7ef4b";
+    hash = "sha256-RQUrjh9hlWS+3Nf43mkohTfS5642DKkLBfbMOHPZbnk=";
+  };
+
+  # Source: tensorflow/lite/tools/cmake/modules/gemmlowp.cmake
+  gemmlowp-src = fetchFromGitHub {
+    owner = "google";
+    repo = "gemmlowp";
+    rev = "16e8662c34917be0065110bfcd9cc27d30f52fdf";
+    hash = "sha256-e6AeRhZioIiTG5R+IA9g2GBqI4o74wijJYmqINLOtQs=";
+  };
+
+  # Source: tensorflow/lite/tools/cmake/modules/ruy.cmake
+  ruy-src = fetchFromGitHub {
+    owner = "google";
+    repo = "ruy";
+    rev = "3286a34cc8de6149ac6844107dfdffac91531e72";
+    hash = "sha256-2l2RA/VHF9VgHzkPtFdtpVQJtgUw+iT7q4rUBT4R3GE=";
+  };
+
+  # Source: tensorflow/lite/tools/cmake/modules/cpuinfo.cmake
+  cpuinfo-src = fetchFromGitHub {
+    owner = "pytorch";
+    repo = "cpuinfo";
+    rev = "8a9210069b5a37dd89ed118a783945502a30a4ae";
+    hash = "sha256-zEhgihmzfuTJkbIqtHuYv/d7F7j6QRJqU9ZHdIwW7bI=";
+  };
+
+  # Source: tensorflow/lite/tools/cmake/modules/xnnpack.cmake
+  xnnpack-src = fetchFromGitHub {
+    owner = "google";
+    repo = "XNNPACK";
+    rev = "25b42dfddb0ee22170d73ff0d4b333ea1e6edfeb";
+    hash = "sha256-b9pGgen4TsbaJu6iJGZjA38GOBUXDS3ktg4bZ3kfpmg=";
+  };
+
+  # Source: tensorflow/lite/tools/cmake/modules/farmhash.cmake
+  farmhash-src = fetchFromGitHub {
+    owner = "google";
+    repo = "farmhash";
+    rev = "0d859a811870d10f53a594927d0d0b97573ad06d";
+    hash = "sha256-J0AhHVOvPFT2SqvQ+evFiBoVfdHthZSBXzAhUepARfA=";
+  };
+
+  # Source: tensorflow/lite/tools/cmake/modules/ml_dtypes.cmake
+  ml_dtypes-src = fetchFromGitHub {
+    owner = "jax-ml";
+    repo = "ml_dtypes";
+    rev = "00d98cd92ade342fef589c0470379abb27baebe9";
+    hash = "sha256-jY3g0+Uebdj+C2HLfXXq1fO/gnJMQQE/AE0RfxjI5f4=";
+  };
+
+  # Source: tensorflow/lite/tools/cmake/modules/flatbuffers.cmake
+  flatbuffers-src = fetchFromGitHub {
+    owner = "google";
+    repo = "flatbuffers";
+    rev = "v25.9.23";
+    hash = "sha256-A9nWfgcuVW3x9MDFeviCUK/oGcWJQwadI8LqNR8BlQw=";
+  };
+
+  # Source: tensorflow/lite/tools/cmake/modules/protobuf.cmake
+  protobuf-src = fetchFromGitHub {
+    owner = "protocolbuffers";
+    repo = "protobuf";
+    rev = "90b73ac3f0b10320315c2ca0d03a5a9b095d2f66";
+    hash = "sha256-17WAhwUvxIQD/QCyQglPVElQ38D/J1FA32hZ8Q8kID0=";
+  };
+
+  # Source: tensorflow/lite/cmake/DownloadPThreadPool.cmake
+  pthreadpool-src = fetchzip {
+    url = "https://github.com/google/pthreadpool/archive/0e6ca13779b57d397a5ba6bfdcaa8a275bc8ea2e.zip";
+    hash = "sha256-FPUKjWARY4TdUq7ni48tnszEdmVYxPXIgtddPBHn/U0=";
+  };
+
+  # Source: tensorflow/third_party/xla/workspace2.bzl (only used on aarch64)
+  kleidiai-src = fetchzip {
+    url = "https://github.com/ARM-software/kleidiai/archive/63205aa90afa6803d8f58bc3081b69288e9f1906.zip";
+    hash = "sha256-//o0/geqeGum6blRpMwDIcCRsYnm2/2illT0+FKxkZ0=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    python3
+  ];
+
+  buildInputs = [
+    zita-resampler
+    lv2
+    libx11
+    cairo
+  ];
+
+  postPatch = ''
+    # 1. Setup TensorFlow source
+    mkdir -p ext/tensorflow
+    cp -r ${finalAttrs.tensorflow-src}/* ext/tensorflow/
+    chmod -R +w ext/tensorflow
+
+    # 2. Patch TensorFlow Lite CMake to disable the profiling proto, core examples,
+    #    benchmark tool and label_image example
+    substituteInPlace ext/tensorflow/tensorflow/lite/CMakeLists.txt \
+      --replace-fail 'add_subdirectory(''${TFLITE_SOURCE_DIR}/profiling/proto)' "" \
+      --replace-fail 'add_subdirectory(''${TF_SOURCE_DIR}/core/example ''${CMAKE_BINARY_DIR}/example_proto_generated)' "" \
+      --replace-fail 'add_subdirectory(''${TFLITE_SOURCE_DIR}/tools/benchmark)' "" \
+      --replace-fail 'add_subdirectory(''${TFLITE_SOURCE_DIR}/examples/label_image)' ""
+
+    # 3. Setup other fetched dependencies in writable paths
+    mkdir -p build-deps
+    for dep in abseil-cpp eigen gemmlowp ruy cpuinfo xnnpack farmhash ml_dtypes flatbuffers protobuf pthreadpool kleidiai; do
+      mkdir -p build-deps/$dep
+    done
+
+    cp -r ${finalAttrs.abseil-cpp-src}/* build-deps/abseil-cpp/
+    cp -r ${finalAttrs.eigen-src}/* build-deps/eigen/
+    cp -r ${finalAttrs.gemmlowp-src}/* build-deps/gemmlowp/
+    cp -r ${finalAttrs.ruy-src}/* build-deps/ruy/
+    cp -r ${finalAttrs.cpuinfo-src}/* build-deps/cpuinfo/
+    cp -r ${finalAttrs.xnnpack-src}/* build-deps/xnnpack/
+    cp -r ${finalAttrs.farmhash-src}/* build-deps/farmhash/
+    cp -r ${finalAttrs.ml_dtypes-src}/* build-deps/ml_dtypes/
+    cp -r ${finalAttrs.flatbuffers-src}/* build-deps/flatbuffers/
+    cp -r ${finalAttrs.protobuf-src}/* build-deps/protobuf/
+    cp -r ${finalAttrs.pthreadpool-src}/* build-deps/pthreadpool/
+    cp -r ${finalAttrs.kleidiai-src}/* build-deps/kleidiai/
+
+    chmod -R +w build-deps
+  '';
+
+  cmakeFlags = [
+    "-DFETCHCONTENT_SOURCE_DIR_ABSEIL-CPP=/build/source/build-deps/abseil-cpp"
+    "-DFETCHCONTENT_SOURCE_DIR_EIGEN=/build/source/build-deps/eigen"
+    "-DFETCHCONTENT_SOURCE_DIR_GEMMLOWP=/build/source/build-deps/gemmlowp"
+    "-DFETCHCONTENT_SOURCE_DIR_RUY=/build/source/build-deps/ruy"
+    "-DFETCHCONTENT_SOURCE_DIR_CPUINFO=/build/source/build-deps/cpuinfo"
+    "-DFETCHCONTENT_SOURCE_DIR_XNNPACK=/build/source/build-deps/xnnpack"
+    "-DFETCHCONTENT_SOURCE_DIR_FARMHASH=/build/source/build-deps/farmhash"
+    "-DFETCHCONTENT_SOURCE_DIR_ML_DTYPES=/build/source/build-deps/ml_dtypes"
+    "-DFETCHCONTENT_SOURCE_DIR_FLATBUFFERS=/build/source/build-deps/flatbuffers"
+    "-DFETCHCONTENT_SOURCE_DIR_PROTOBUF=/build/source/build-deps/protobuf"
+    "-DFETCHCONTENT_SOURCE_DIR_PTHREADPOOL=/build/source/build-deps/pthreadpool"
+    "-DFETCHCONTENT_SOURCE_DIR_KLEIDIAI=/build/source/build-deps/kleidiai"
+
+    # Committed under the project's ext/ directory, matching the pinned TF versions
+    "-DFETCHCONTENT_SOURCE_DIR_FFT2D=/build/source/ext/fft2d/OouraFFT-1.0"
+    "-DFETCHCONTENT_SOURCE_DIR_NEON2SSE=/build/source/ext/neon2sse/ARM_NEON_2_x86_SSE-a15b489e1222b2087007546b4912e21293ea86ff"
+    "-DFETCHCONTENT_SOURCE_DIR_FP16=/build/source/ext/fp16/FP16-0a92994d729ff76a58f692d3028ca1b64b145d91"
+    "-DFETCHCONTENT_SOURCE_DIR_FXDIV=/build/source/ext/fxdiv/FXdiv-b408327ac2a15ec3e43352421954f5b1967701d1"
+
+    "-DPTHREADPOOL_SOURCE_DIR=/build/source/build-deps/pthreadpool"
+    "-DKLEIDIAI_SOURCE_DIR=/build/source/build-deps/kleidiai"
+    "-DFP16_SOURCE_DIR=/build/source/ext/fp16/FP16-0a92994d729ff76a58f692d3028ca1b64b145d91"
+    "-DFXDIV_SOURCE_DIR=/build/source/ext/fxdiv/FXdiv-b408327ac2a15ec3e43352421954f5b1967701d1"
+  ]
+  ++ lib.optionals (stdenv.hostPlatform != stdenv.buildPlatform) [
+    "-DTFLITE_HOST_TOOLS_DIR=${
+      buildPackages.flatbuffers.overrideAttrs (oldAttrs: {
+        version = "25.9.23";
+        src = finalAttrs.flatbuffers-src;
+      })
+    }/bin"
+  ];
+
+  postInstall = ''
+    mkdir -p $out/lib/lv2
+    mv $out/guitarmidi.lv2 $out/lib/lv2/
+  '';
+
+  passthru.updateScript = ./update.sh;
+
+  meta = {
+    description = "A concept for guitar to midi as an lv2 plugin";
+    homepage = "https://github.com/geraldmwangi/GuitarMidi-LV2";
+    license = lib.licenses.lgpl2Plus;
+    maintainers = with lib.maintainers; [ eymeric ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/by-name/gu/guitarmidi-lv2/update.py b/pkgs/by-name/gu/guitarmidi-lv2/update.py
new file mode 100755
index 000000000000..a89d359599cc
--- /dev/null
+++ b/pkgs/by-name/gu/guitarmidi-lv2/update.py
@@ -0,0 +1,223 @@
+#!/usr/bin/env python3
+import json
+import os
+import re
+import subprocess
+import urllib.request
+
+OWNER = "geraldmwangi"
+REPO = "GuitarMidi-LV2"
+PNAME = "guitarmidi-lv2"
+PACKAGE_FILE = "pkgs/by-name/gu/guitarmidi-lv2/package.nix"
+
+
+def fetch_json(url):
+    req = urllib.request.Request(
+        url, headers={"User-Agent": "Nixpkgs-Updater-GuitarMidi-LV2"}
+    )
+    with urllib.request.urlopen(req) as response:
+        return json.loads(response.read().decode("utf-8"))
+
+
+def fetch_raw(url):
+    req = urllib.request.Request(
+        url, headers={"User-Agent": "Nixpkgs-Updater-GuitarMidi-LV2"}
+    )
+    with urllib.request.urlopen(req) as response:
+        return response.read().decode("utf-8")
+
+
+def prefetch_hash(url):
+    cmd = ["nix", "store", "prefetch-file", "--json", "--unpack", url]
+    res = subprocess.run(cmd, capture_output=True, text=True, check=True)
+    out = json.loads(res.stdout)
+    return out["hash"]
+
+
+def main():
+    print("Fetching latest release from GitHub...")
+    latest_release = fetch_json(
+        f"https://api.github.com/repos/{OWNER}/{REPO}/releases/latest"
+    )
+    latest_version = latest_release["tag_name"].lstrip("v")
+
+    with open(PACKAGE_FILE, "r") as f:
+        content = f.read()
+
+    current_version = re.search(r'version = "([^"]+)";', content).group(1)
+
+    if current_version == latest_version:
+        print(f"guitarmidi-lv2 is up-to-date: {current_version}")
+        return
+
+    print(f"Updating guitarmidi-lv2 from {current_version} to {latest_version}...")
+
+    # Update main version and source hash
+    main_url = f"https://github.com/{OWNER}/{REPO}/archive/v{latest_version}.tar.gz"
+    main_hash = prefetch_hash(main_url)
+
+    content = re.sub(r'version = "[^"]+";', f'version = "{latest_version}";', content)
+    # Find the src fetchFromGitHub hash and update it
+    # We want to replace the first hash after the pname/version
+    src_match = re.search(
+        r"src = fetchFromGitHub \{[^}]+hash = \"([^\"]+)\";", content
+    )
+    if src_match:
+        content = content.replace(src_match.group(1), main_hash, 1)
+
+    # Fetch submodule commit of ext/tensorflow
+    print("Fetching ext/tensorflow submodule commit...")
+    ext_contents = fetch_json(
+        f"https://api.github.com/repos/{OWNER}/{REPO}/contents/ext?ref=v{latest_version}"
+    )
+    tf_commit = None
+    for item in ext_contents:
+        if item["name"] == "tensorflow":
+            tf_commit = item["sha"]
+            break
+
+    if not tf_commit:
+        raise Exception("Could not find ext/tensorflow submodule in repository contents!")
+
+    print(f"TensorFlow submodule commit: {tf_commit}")
+
+    # Fetch new TensorFlow source hash
+    tf_url = f"https://github.com/tensorflow/tensorflow/archive/{tf_commit}.tar.gz"
+    tf_hash = prefetch_hash(tf_url)
+
+    tf_block = re.search(
+        r"tensorflow-src = fetchFromGitHub \{[^}]+rev = \"([^\"]+)\";[^}]+hash = \"([^\"]+)\";",
+        content,
+    )
+    if tf_block:
+        content = content.replace(tf_block.group(1), tf_commit, 1)
+        content = content.replace(tf_block.group(2), tf_hash, 1)
+
+    # Fetch and parse the CMake modules for each dependency
+    deps = {
+        "abseil-cpp": {
+            "cmake_file": "abseil-cpp.cmake",
+            "owner": "abseil",
+            "repo": "abseil-cpp",
+        },
+        "eigen": {
+            "cmake_file": "eigen.cmake",
+            "owner": "libeigen",
+            "repo": "eigen",
+            "is_gitlab": True,
+        },
+        "gemmlowp": {
+            "cmake_file": "gemmlowp.cmake",
+            "owner": "google",
+            "repo": "gemmlowp",
+        },
+        "ruy": {"cmake_file": "ruy.cmake", "owner": "google", "repo": "ruy"},
+        "cpuinfo": {
+            "cmake_file": "cpuinfo.cmake",
+            "owner": "pytorch",
+            "repo": "cpuinfo",
+        },
+        "xnnpack": {
+            "cmake_file": "xnnpack.cmake",
+            "owner": "google",
+            "repo": "XNNPACK",
+        },
+        "farmhash": {
+            "cmake_file": "farmhash.cmake",
+            "owner": "google",
+            "repo": "farmhash",
+        },
+        "ml_dtypes": {
+            "cmake_file": "ml_dtypes.cmake",
+            "owner": "jax-ml",
+            "repo": "ml_dtypes",
+        },
+        "flatbuffers": {
+            "cmake_file": "flatbuffers.cmake",
+            "owner": "google",
+            "repo": "flatbuffers",
+        },
+        "protobuf": {
+            "cmake_file": "protobuf.cmake",
+            "owner": "protocolbuffers",
+            "repo": "protobuf",
+        },
+    }
+
+    for dep_name, info in deps.items():
+        print(f"Parsing CMake module for {dep_name}...")
+        cmake_url = f"https://raw.githubusercontent.com/tensorflow/tensorflow/{tf_commit}/tensorflow/lite/tools/cmake/modules/{info['cmake_file']}"
+        cmake_src = fetch_raw(cmake_url)
+
+        dep_commit = re.search(r"GIT_TAG\s+([a-f0-9]{40})", cmake_src)
+        if not dep_commit:
+            # Fallback to tag/version format if not 40-char SHA
+            dep_commit = re.search(r"GIT_TAG\s+(\S+)", cmake_src)
+
+        if not dep_commit:
+            raise Exception(f"Could not find GIT_TAG inside {info['cmake_file']}!")
+
+        commit_sha = dep_commit.group(1)
+        print(f"  Commit: {commit_sha}")
+
+        # Compute SRI hash
+        if info.get("is_gitlab"):
+            dep_url = f"https://gitlab.com/api/v4/projects/{info['owner']}%2F{info['repo']}/repository/archive.tar.gz?sha={commit_sha}"
+        else:
+            dep_url = (
+                f"https://github.com/{info['owner']}/{info['repo']}/archive/{commit_sha}.tar.gz"
+            )
+
+        print(f"  Prefetching hash for {dep_name}...")
+        dep_hash = prefetch_hash(dep_url)
+        print(f"  Hash: {dep_hash}")
+
+        # Update commit and hash in package.nix
+        dep_block = re.search(
+            dep_name
+            + r"-src = fetchFromGit(Hub|Lab) \{[^}]+rev = \"([^\"]+)\";[^}]+hash = \"([^\"]+)\";",
+            content,
+        )
+        if dep_block:
+            content = content.replace(dep_block.group(2), commit_sha, 1)
+            content = content.replace(dep_block.group(3), dep_hash, 1)
+
+    # Fetch and update subdirectories under ext/ for: kleidiai, pthreadpool, fp16, fxdiv, fft2d
+    exts = ["kleidiai", "pthreadpool", "fp16", "fxdiv", "fft2d"]
+    for ext_name in exts:
+        print(f"Fetching subdirectories for ext/{ext_name}...")
+        subdirs = fetch_json(
+            f"https://api.github.com/repos/{OWNER}/{REPO}/contents/ext/{ext_name}?ref=v{latest_version}"
+        )
+        dir_name = None
+        for item in subdirs:
+            if item["type"] == "dir":
+                dir_name = item["name"]
+                break
+
+        if not dir_name:
+            # Fallback if no directory found (e.g. flatbuffers subdirectory structure is flat/direct)
+            continue
+
+        print(f"  Found directory: {dir_name}")
+
+        # Update CMake flags and path names in package.nix
+        # Replace occurrences like: /build/source/ext/kleidiai/kleidiai-xxxx
+        content = re.sub(
+            rf"/build/source/ext/{ext_name}/[a-zA-Z0-9_\.-]+",
+            f"/build/source/ext/{ext_name}/{dir_name}",
+            content,
+        )
+
+    # Write changes back
+    with open(PACKAGE_FILE, "w") as f:
+        f.write(content)
+
+    print("Formatting package.nix with nixfmt...")
+    subprocess.run(["nixfmt", PACKAGE_FILE], check=True)
+
+    print("Successfully updated package.nix and all pinned dependencies!")
+
+
+if __name__ == "__main__":
+    main()
diff --git a/pkgs/by-name/gu/guitarmidi-lv2/update.sh b/pkgs/by-name/gu/guitarmidi-lv2/update.sh
new file mode 100755
index 000000000000..f0eaa0c037a8
--- /dev/null
+++ b/pkgs/by-name/gu/guitarmidi-lv2/update.sh
@@ -0,0 +1,7 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p bash python3 curl jq common-updater-scripts nix
+
+set -euo pipefail
+
+dirname=$(dirname "$0")
+python3 "$dirname/update.py"
