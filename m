From: "Arik" <40479733+ArikRahman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/11] jank: init at 0.1
Date: Sat, 18 Jul 2026 04:18:09 +0000
Message-ID: <543118.patch.7a2aa170e357@nixpkgs.nixlore.dev>
In-Reply-To: <543118@nixpkgs.nixlore.dev>
References: <543118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543118/commits/7a2aa170e3571f031daaccc8e8fee3fff3b9eae7
X-GitHub-Login: ArikRahman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add package definition for jank language with dependencies and build instructions.
---
 pkgs/by-name/ja/jank/package.nix | 125 +++++++++++++++++++++++++++++++
 1 file changed, 125 insertions(+)
 create mode 100644 pkgs/by-name/ja/jank/package.nix

diff --git a/pkgs/by-name/ja/jank/package.nix b/pkgs/by-name/ja/jank/package.nix
new file mode 100644
index 000000000000..369fc375d20a
--- /dev/null
+++ b/pkgs/by-name/ja/jank/package.nix
@@ -0,0 +1,125 @@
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
+in
+llvmPackages.stdenv.mkDerivation (finalAttrs: {
+  pname = "jank";
+  version = "unstable-0.1-alpha-2026-05-22";
+
+  # add these two lines to satisfy nix tests, and remember to nix fmt before commit
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "jank-lang";
+    repo = "jank";
+    # rev = "86cd33b8edb7504209719f43391a185b84211a0c";
+    rev = "7d185b25dacce7950bf7194830aad90c5b1bb6aa";
+    # hash = lib.fakeHash;
+    hash = "sha256-og8BVjFAQwlS2M9js6+5lk6VMZXLuySH+eC5pLvmA8I=";
+    fetchSubmodules = true;
+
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
+  postPatch = ''
+    patchShebangs ./compiler+runtime/bin/ar-merge
+  '';
+  # new pkgs must fortify to satisfy nixpkgs tests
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
+  ];
+
+  # This runs as a bash script just before CMake configures the project
+  preConfigure = ''
+    local cxxFlags="$(cat ${llvmPackages.clang}/nix-support/cc-cflags) $(cat ${llvmPackages.clang}/nix-support/libc-crt1-cflags)"
+
+    local linkerFlags="$(cat ${llvmPackages.clang}/nix-support/cc-ldflags) -Wl,-rpath,${llvmPackages.stdenv.cc.libc}/lib -L${lib.getLib llvmPackages.libllvm}/lib -L${lib.getLib bzip2}/lib -L${lib.getLib openssl}/lib -L${lib.getLib zlib}/lib -L${lib.getLib zstd}/lib -L${lib.getLib libedit}/lib -L${lib.getLib libxml2}/lib"
+
+    # Append to the array created by structuredAttrs
+    cmakeFlags+=(
+      "-DCMAKE_CXX_FLAGS=$cxxFlags"
+      "-DCMAKE_EXE_LINKER_FLAGS=$linkerFlags"
+      "-DCMAKE_SHARED_LINKER_FLAGS=$linkerFlags"
+      "-DCMAKE_MODULE_LINKER_FLAGS=$linkerFlags"
+    )
+  '';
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
+    maintainers = [ ];
+    platforms = platforms.linux ++ platforms.darwin;
+    mainProgram = "jank";
+  };
+})
