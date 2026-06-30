From: "thomasjm" <tom@codedown.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cpp-interop: init at 1.9.0
Date: Tue, 30 Jun 2026 00:13:49 +0000
Message-ID: <536846.patch.4c1ab8d50d92@nixpkgs.nixlore.dev>
In-Reply-To: <536846@nixpkgs.nixlore.dev>
References: <536846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536846/commits/4c1ab8d50d92129bd855a8f72a5d5cd647ee6a8b
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cp/cpp-interop/package.nix | 118 ++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix         |   3 +
 2 files changed, 121 insertions(+)
 create mode 100644 pkgs/by-name/cp/cpp-interop/package.nix

diff --git a/pkgs/by-name/cp/cpp-interop/package.nix b/pkgs/by-name/cp/cpp-interop/package.nix
new file mode 100644
index 000000000000..47ffdcbfc2ba
--- /dev/null
+++ b/pkgs/by-name/cp/cpp-interop/package.nix
@@ -0,0 +1,118 @@
+{
+  lib,
+  fetchFromGitHub,
+  cmake,
+  ninja,
+  python3,
+  llvmPackages_21,
+  libffi,
+  libxml2,
+  ncurses,
+  zlib,
+  zstd,
+
+  # Which interpreter backend to build against. CppInterOp can use either
+  # clang-repl (from upstream LLVM/Clang) or Cling. They are mutually exclusive.
+  interpreter ? "clang-repl", # "clang-repl" | "cling"
+}:
+
+let
+  llvmPackages = llvmPackages_21;
+  inherit (llvmPackages) stdenv;
+
+  useCling = interpreter == "cling";
+  llvm = llvmPackages.llvm;
+  clang = llvmPackages.clang-unwrapped;
+in
+
+assert lib.assertOneOf "interpreter" interpreter [
+  "clang-repl"
+  "cling"
+];
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "cpp-interop-${interpreter}";
+  version = "1.9.0";
+
+  src = fetchFromGitHub {
+    owner = "compiler-research";
+    repo = "CppInterOp";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-am2WObER9dlNQU/VMTY2ScMe/w8c4N8m/DVyNwHiBnw=";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+    python3
+  ];
+
+  buildInputs = [
+    llvm
+    clang
+    libffi
+    libxml2
+    ncurses
+    zlib
+    zstd
+  ];
+
+  cmakeFlags = [
+    (lib.cmakeBool "BUILD_SHARED_LIBS" true)
+    (lib.cmakeBool "CPPINTEROP_USE_CLING" useCling)
+    (lib.cmakeBool "CPPINTEROP_USE_REPL" (!useCling))
+    # The unit tests pull in GoogleTest and lit from the LLVM build tree, which
+    # is not exposed by the nixpkgs LLVM packaging. Keep them off for now.
+    (lib.cmakeBool "CPPINTEROP_ENABLE_TESTING" false)
+    "-DLLVM_DIR=${llvm.dev}/lib/cmake/llvm"
+    "-DClang_DIR=${clang.dev}/lib/cmake/clang"
+  ];
+
+  # Smoke test: drive the interpreter to JIT-compile and run a function, proving
+  # the installed library, headers and runtime linking all work together.
+  doInstallCheck = !useCling;
+  installCheckPhase = ''
+    runHook preInstallCheck
+
+    cat > smoke.cpp <<'EOF'
+    #include "CppInterOp/CppInterOp.h"
+    #include <cstdio>
+    int main() {
+      Cpp::CreateInterpreter();
+      if (Cpp::Declare("int square(int x) { return x * x; }") != 0) return 1;
+      bool hadError = false;
+      intptr_t result = Cpp::Evaluate("square(7)", &hadError);
+      if (hadError) return 2;
+      if (result != 49) { std::printf("expected 49, got %ld\n", (long)result); return 3; }
+      if (Cpp::GetNamed("square") == nullptr) return 4;
+      return 0;
+    }
+    EOF
+
+    $CXX -std=c++17 smoke.cpp -I$out/include -L$out/lib -lclangCppInterOp -o smoke
+    LD_LIBRARY_PATH=$out/lib ./smoke
+
+    runHook postInstallCheck
+  '';
+
+  meta = {
+    description = "Clang-based C++ interoperability library (${interpreter} backend)";
+    homepage = "https://github.com/compiler-research/CppInterOp";
+    changelog = "https://github.com/compiler-research/CppInterOp/releases/tag/v${finalAttrs.version}";
+    license = with lib.licenses; [
+      asl20
+      llvm-exception
+    ];
+    maintainers = with lib.maintainers; [ thomasjm ];
+    platforms = lib.platforms.unix;
+    # The cling backend needs a Cling built against the same LLVM (19-21) as
+    # CppInterOp, plus Cling's matching LLVM/Clang toolchain for the build. The
+    # nixpkgs `cling` is still an LLVM 18 fork, so this variant cannot be built
+    # yet; the clang-repl backend is the supported one. Flip this off once a
+    # compatible Cling is packaged.
+    broken = useCling;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 230cf302f47d..6ab80c73da9e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1874,6 +1874,9 @@ with pkgs;
     singleBinary = false;
   };
 
+  cpp-interop-clang-repl = cpp-interop.override { interpreter = "clang-repl"; };
+  cpp-interop-cling = cpp-interop.override { interpreter = "cling"; };
+
   cron = isc-cron;
 
   # Top-level fix-point used in `cudaPackages`' internals
