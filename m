From: "Kiran Shila" <me@kiranshila.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] psrdada: init at 1.2.3
Date: Sun, 10 May 2026 21:47:31 +0000
Message-ID: <518863.patch.c5657ffe501b@nixpkgs.nixlore.dev>
In-Reply-To: <518863@nixpkgs.nixlore.dev>
References: <518863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518863/commits/c5657ffe501bb197dc103ba2ee46fac4d71ce77f
X-GitHub-Login: activexray
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ps/psrdada/package.nix | 58 +++++++++++++++++++++++++++++
 pkgs/by-name/ps/psrdada/update.sh   | 21 +++++++++++
 2 files changed, 79 insertions(+)
 create mode 100644 pkgs/by-name/ps/psrdada/package.nix
 create mode 100755 pkgs/by-name/ps/psrdada/update.sh

diff --git a/pkgs/by-name/ps/psrdada/package.nix b/pkgs/by-name/ps/psrdada/package.nix
new file mode 100644
index 000000000000..7ba52077bd7c
--- /dev/null
+++ b/pkgs/by-name/ps/psrdada/package.nix
@@ -0,0 +1,58 @@
+{
+  lib,
+  stdenv,
+  fetchgit,
+  cmake,
+  hwloc,
+  rdma-core,
+  config,
+  cudaSupport ? config.cudaSupport,
+  cudaPackages,
+}:
+let
+  effectiveStdenv = if cudaSupport then cudaPackages.backendStdenv else stdenv;
+in
+effectiveStdenv.mkDerivation (finalAttrs: {
+  pname = "psrdada";
+  version = "1.2.3";
+
+  src = fetchgit {
+    url = "https://git.code.sf.net/p/psrdada/code";
+    rev = "refs/tags/${finalAttrs.version}";
+    hash = "sha256-yK1Ma+pHsyPZ02m+VcYvZw56OKI879YLLYhjgfkJYCo=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+  ]
+  ++ lib.optionals cudaSupport [ cudaPackages.cuda_nvcc ];
+
+  buildInputs = [
+    hwloc
+    rdma-core
+  ]
+  ++ lib.optionals cudaSupport [ cudaPackages.cuda_cudart ];
+
+  # They hard-code arch in their CMakeLists for some reason
+  cmakeFlags = lib.optionals cudaSupport [
+    (lib.cmakeFeature "CMAKE_CUDA_ARCHITECTURES" cudaPackages.flags.cmakeCudaArchitecturesString)
+  ];
+
+  strictDeps = true;
+
+  __structuredAttrs = true;
+
+  passthru.updateScript = ./update.sh;
+
+  meta = {
+    description = "Distributed data acquisition library for pulsar astronomy";
+    homepage = "https://psrdada.sourceforge.net/";
+    changelog = "https://sourceforge.net/p/psrdada/code/ci/${finalAttrs.version}/tree/";
+    license = with lib.licenses; [
+      afl21
+      gpl3Only
+    ];
+    maintainers = with lib.maintainers; [ kiranshila ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/by-name/ps/psrdada/update.sh b/pkgs/by-name/ps/psrdada/update.sh
new file mode 100755
index 000000000000..2815961a324f
--- /dev/null
+++ b/pkgs/by-name/ps/psrdada/update.sh
@@ -0,0 +1,21 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p common-updater-scripts git gnused gnugrep coreutils
+set -euo pipefail
+
+repo="https://git.code.sf.net/p/psrdada/code"
+
+# Get tags, strip refs/tags/ prefix, filter to numeric x.y.z, sort semver-aware, take latest
+latest=$(git ls-remote --tags --refs "$repo" \
+    | awk '{print $2}' \
+    | sed 's|refs/tags/||' \
+    | grep -E '^[0-9]+\.[0-9]+\.[0-9]+$' \
+    | sort -V \
+    | tail -n1)
+
+if [[ -z "$latest" ]]; then
+    echo "No tags found" >&2
+    exit 1
+fi
+
+# UPDATE_NIX_ATTR_PATH is set by nixpkgs' update.nix runner
+update-source-version "${UPDATE_NIX_ATTR_PATH:-psrdada}" "$latest"
