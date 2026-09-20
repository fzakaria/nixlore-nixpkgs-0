From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libllvm7: init at 7.1.0
Date: Sun, 20 Sep 2026 09:26:52 +0000
Message-ID: <565179.patch.37727e17ff3b@nixpkgs.nixlore.dev>
In-Reply-To: <565179@nixpkgs.nixlore.dev>
References: <565179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565179/commits/37727e17ff3b058a3ca8bb88fc22297ee263e60a
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libllvm7/package.nix | 74 ++++++++++++++++++++++++++++
 1 file changed, 74 insertions(+)
 create mode 100644 pkgs/by-name/li/libllvm7/package.nix

diff --git a/pkgs/by-name/li/libllvm7/package.nix b/pkgs/by-name/li/libllvm7/package.nix
new file mode 100644
index 000000000000..6b275d0d7f09
--- /dev/null
+++ b/pkgs/by-name/li/libllvm7/package.nix
@@ -0,0 +1,74 @@
+{
+  lib,
+  gcc13Stdenv,
+  fetchurl,
+  cmake,
+  ninja,
+  python3,
+  zlib,
+}:
+
+# Needed by numba-cuda-mlir to support GPUs below sm_100.
+gcc13Stdenv.mkDerivation (finalAttrs: {
+  pname = "libllvm7";
+  version = "7.1.0";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchurl {
+    url = "https://github.com/llvm/llvm-project/releases/download/llvmorg-${finalAttrs.version}/llvm-${finalAttrs.version}.src.tar.xz";
+    hash = "sha256-G8ybKFB03th7iPqu3duI5rXWwzHfz7V9fzOT3WIrN2Q=";
+  };
+
+  # CMP0051 was removed in cmake 4
+  postPatch = ''
+    substituteInPlace CMakeLists.txt \
+      --replace-fail \
+        "cmake_policy(SET CMP0051 OLD)" \
+        "cmake_policy(SET CMP0051 NEW)"
+  '';
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+    python3
+  ];
+
+  buildInputs = [
+    zlib
+  ];
+
+  cmakeFlags = [
+    (lib.cmakeFeature "CMAKE_BUILD_TYPE" "Release")
+    (lib.cmakeFeature "CMAKE_POLICY_VERSION_MINIMUM" "3.5")
+    (lib.cmakeFeature "LLVM_TARGETS_TO_BUILD" "NVPTX")
+    (lib.cmakeBool "LLVM_BUILD_LLVM_DYLIB" true)
+    (lib.cmakeBool "LLVM_BUILD_TOOLS" false)
+    (lib.cmakeBool "LLVM_BUILD_UTILS" false)
+    (lib.cmakeBool "LLVM_BUILD_EXAMPLES" false)
+    (lib.cmakeBool "LLVM_INCLUDE_TESTS" false)
+    (lib.cmakeBool "LLVM_INCLUDE_BENCHMARKS" false)
+    (lib.cmakeBool "LLVM_INCLUDE_DOCS" false)
+    (lib.cmakeBool "LLVM_ENABLE_TERMINFO" false)
+    (lib.cmakeBool "LLVM_ENABLE_ZLIB" true)
+  ];
+
+  ninjaFlags = [ "LLVM" ];
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm555 lib/libLLVM-7*.so $out/lib/libLLVM-7.so
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "LLVM 7 shared library, for numba-cuda-mlir's NVVM IR downgrade path";
+    homepage = "https://llvm.org/";
+    license = lib.licenses.ncsa;
+    teams = [ lib.teams.cuda ];
+    platforms = lib.platforms.linux;
+  };
+})
