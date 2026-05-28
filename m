From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/15] tokenspeed-triton-llvm: init at 23.0.0-unstable-2026-04-08
Date: Thu, 28 May 2026 08:39:41 +0000
Message-ID: <525141.patch.8f13994f94aa@nixpkgs.nixlore.dev>
In-Reply-To: <525141@nixpkgs.nixlore.dev>
References: <525141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525141/commits/8f13994f94aaa443e1568ba71c7f86d3f4b53c86
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../to/tokenspeed-triton-llvm/package.nix     | 84 +++++++++++++++++++
 1 file changed, 84 insertions(+)
 create mode 100644 pkgs/by-name/to/tokenspeed-triton-llvm/package.nix

diff --git a/pkgs/by-name/to/tokenspeed-triton-llvm/package.nix b/pkgs/by-name/to/tokenspeed-triton-llvm/package.nix
new file mode 100644
index 000000000000..f170069a691b
--- /dev/null
+++ b/pkgs/by-name/to/tokenspeed-triton-llvm/package.nix
@@ -0,0 +1,84 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  python3,
+  llvmTargetsToBuild ? [ "NATIVE" ], # "NATIVE" resolves into x86 or aarch64 depending on stdenv
+  llvmProjectsToBuild ? [
+    # Required for building triton>=3.7.0
+    # https://github.com/triton-lang/triton/blob/a34f373ba47899831f3de3c83cd8f4877bf23d69/third_party/nvidia/CMakeLists.txt#L14
+    "clang"
+
+    # Required for building triton>=3.5.0
+    # https://github.com/triton-lang/triton/blob/c3c476f357f1e9768ea4e45aa5c17528449ab9ef/third_party/amd/CMakeLists.txt#L6
+    "lld"
+
+    "llvm"
+    "mlir"
+  ],
+}:
+
+let
+  llvmNativeTarget =
+    if stdenv.hostPlatform.isx86_64 then
+      "X86"
+    else if stdenv.hostPlatform.isAarch64 then
+      "AArch64"
+    else
+      throw "Currently unsupported LLVM platform '${stdenv.hostPlatform.config}'";
+
+  inferNativeTarget = t: if t == "NATIVE" then llvmNativeTarget else t;
+  llvmTargetsToBuild' = [
+    "AMDGPU"
+    "NVPTX"
+  ]
+  ++ map inferNativeTarget llvmTargetsToBuild;
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "tokenspeed-triton-llvm";
+  version = "23.0.0-unstable-2026-04-08"; # See cmake/Modules/LLVMVersion.cmake
+
+  # See https://github.com/lightseekorg/triton/blob/v3.7.10.post20260530/cmake/llvm-info.json
+  src = fetchFromGitHub {
+    owner = "llvm";
+    repo = "llvm-project";
+    rev = "87717bf9f81f7b29466c5d9a30a3453bdfc93941";
+    hash = "sha256-8+Q19pOgovZgpN0it5TDrrQfXZFGiIRoP0Ha5dLQJp0=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    python3
+  ];
+
+  preConfigure = ''
+    cd llvm
+  '';
+
+  cmakeFlags = [
+    (lib.cmakeFeature "LLVM_TARGETS_TO_BUILD" (lib.concatStringsSep ";" llvmTargetsToBuild'))
+    (lib.cmakeFeature "LLVM_ENABLE_PROJECTS" (lib.concatStringsSep ";" llvmProjectsToBuild))
+    (lib.cmakeBool "LLVM_INSTALL_UTILS" true)
+  ];
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  requiredSystemFeatures = [ "big-parallel" ];
+
+  meta = {
+    description = "Collection of modular and reusable compiler and toolchain technologies";
+    homepage = "https://github.com/llvm/llvm-project";
+    license =
+      with lib.licenses;
+      AND [
+        ncsa
+        (WITH asl20 llvm-exception)
+      ];
+    maintainers = with lib.maintainers; [
+      prince213
+    ];
+    platforms = with lib.platforms; aarch64 ++ x86;
+  };
+})
