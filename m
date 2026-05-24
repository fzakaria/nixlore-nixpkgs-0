From: "ArikRahman" <arik@tamu.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] Add: package.nix
Date: Sun, 24 May 2026 19:55:30 +0000
Message-ID: <523741.patch.a31ae31d7a7e@nixpkgs.nixlore.dev>
In-Reply-To: <523741@nixpkgs.nixlore.dev>
References: <523741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523741/commits/a31ae31d7a7e4c931b18a2398f8b700bcae3079d
X-GitHub-Login: ArikRahman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

New package that successfully builds on NixOS into the result folder
with working REPL
---
 pkgs/by-name/ja/jank/package.nix | 130 +++++++++++++++++++++++++++++++
 1 file changed, 130 insertions(+)
 create mode 100644 pkgs/by-name/ja/jank/package.nix

diff --git a/pkgs/by-name/ja/jank/package.nix b/pkgs/by-name/ja/jank/package.nix
new file mode 100644
index 000000000000..8c5f23907c3d
--- /dev/null
+++ b/pkgs/by-name/ja/jank/package.nix
@@ -0,0 +1,130 @@
+{
+  lib,
+  fetchFromGitHub,
+  llvmPackages_22,
+  cmake,
+  ninja,
+  git,
+  bzip2,
+  openssl,
+  zstd,
+  zlib,
+  libedit,
+  libxml2,
+  boost,
+  glibcLocales,
+}:
+
+let
+  llvmPackages = llvmPackages_22;
+
+  libdwarf-lite-src = fetchFromGitHub {
+    owner = "jeremy-rifkin";
+    repo = "libdwarf-lite";
+    rev = "5e71a74491dddc231664bbcd6a8cf8a8643918e9";
+    hash = "sha256-qHikjAG5xuuHquqqKGuiDHXVZSlg/MbNp9JNSAKM/Hs=";
+  };
+
+  zstd-src = fetchFromGitHub {
+    owner = "facebook";
+    repo = "zstd";
+    rev = "v1.5.7";
+    hash = "sha256-tNFWIT9ydfozB8dWcmTMuZLCQmQudTFJIkSr0aG7S44=";
+  };
+
+  cmakeCxxFlags = lib.concatStringsSep " " [
+    (lib.trim (lib.readFile "${llvmPackages.clang}/nix-support/cc-cflags"))
+    (lib.trim (lib.readFile "${llvmPackages.clang}/nix-support/libc-crt1-cflags"))
+  ];
+
+  cmakeLinkerFlags = lib.concatStringsSep " " [
+    (lib.trim (lib.readFile "${llvmPackages.clang}/nix-support/cc-ldflags"))
+    "-Wl,-rpath,${llvmPackages.stdenv.cc.libc}/lib"
+    "-L${lib.getLib llvmPackages.libllvm}/lib"
+    "-L${lib.getLib bzip2}/lib"
+    "-L${lib.getLib openssl}/lib"
+    "-L${lib.getLib zlib}/lib"
+    "-L${lib.getLib zstd}/lib"
+    "-L${lib.getLib libedit}/lib"
+    "-L${lib.getLib libxml2}/lib"
+  ];
+in
+llvmPackages.stdenv.mkDerivation (finalAttrs: {
+  __structuredAttrs = true;
+  strictDeps = true;
+  pname = "jank";
+  version = "unstable-0.1-alpha-2026-05-22";
+
+  src = fetchFromGitHub {
+    owner = "jank-lang";
+    repo = "jank";
+    rev = "86cd33b8edb7504209719f43391a185b84211a0c";
+    hash = "sha256-+AN13Njo7SRynfYuskkS5QSvnRCsjq/DWl3XG4fXit0=";
+    fetchSubmodules = true;
+  };
+
+  nativeBuildInputs = [
+    llvmPackages.clang
+    llvmPackages.libclang.dev
+    cmake
+    git
+    ninja
+    glibcLocales
+  ];
+
+  buildInputs = [
+    llvmPackages.libllvm.dev
+    bzip2
+    openssl
+    zstd
+    libedit
+    libxml2
+    boost
+  ];
+
+  # checkInputs = [
+  #   glibcLocales
+  # ];
+
+  postPatch = ''
+    patchShebangs ./compiler+runtime/bin/ar-merge
+  '';
+
+  hardeningDisable = [ "fortify" ];
+
+  cmakeBuildDir = "compiler+runtime/build";
+  cmakeDir = "..";
+
+  cmakeFlags = [
+    "-DCMAKE_SKIP_RPATH=ON"
+    "-DFETCHCONTENT_SOURCE_DIR_LIBDWARF=${libdwarf-lite-src}"
+    "-DFETCHCONTENT_SOURCE_DIR_ZSTD=${zstd-src}"
+    (lib.cmakeBool "jank_unity_build" true)
+    (lib.cmakeBool "jank_test" finalAttrs.doCheck)
+    (lib.cmakeBool "jank_force_phase_2" true)
+    "-DCMAKE_CXX_FLAGS=${cmakeCxxFlags}"
+    "-DCMAKE_EXE_LINKER_FLAGS=${cmakeLinkerFlags}"
+    "-DCMAKE_SHARED_LINKER_FLAGS=${cmakeLinkerFlags}"
+    "-DCMAKE_MODULE_LINKER_FLAGS=${cmakeLinkerFlags}"
+  ];
+
+  env = {
+    LC_ALL = "C.UTF-8";
+  };
+
+  doCheck = true;
+  checkPhase = ''
+    pushd ..
+    ./build/jank-test
+    popd
+  '';
+
+  meta = with lib; {
+    description = "The native Clojure dialect hosted on LLVM with seamless C++ interop";
+    homepage = "https://jank-lang.org";
+    license = licenses.mpl20;
+    maintainers = with maintainers; [ arik ];
+    platforms = platforms.linux ++ platforms.darwin;
+    mainProgram = "jank";
+  };
+})
