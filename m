From: "samir" <samirbgno@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lito: init at 0.8.8
Date: Mon, 09 Nov 2026 16:10:44 +0000
Message-ID: <585553.patch.0eee251e5ceb@nixpkgs.nixlore.dev>
In-Reply-To: <585553@nixpkgs.nixlore.dev>
References: <585553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585553/commits/0eee251e5cebcc1dc99fdfe8186d3aa005ea719b
X-GitHub-Login: samirbgno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/lito/deps.json   |  26 ++++++++
 pkgs/by-name/li/lito/package.nix | 110 +++++++++++++++++++++++++++++++
 2 files changed, 136 insertions(+)
 create mode 100644 pkgs/by-name/li/lito/deps.json
 create mode 100644 pkgs/by-name/li/lito/package.nix

diff --git a/pkgs/by-name/li/lito/deps.json b/pkgs/by-name/li/lito/deps.json
new file mode 100644
index 000000000000..aa098365fde3
--- /dev/null
+++ b/pkgs/by-name/li/lito/deps.json
@@ -0,0 +1,26 @@
+{
+  "rstd": {
+    "owner": "litocpp",
+    "repo": "rstd",
+    "rev": "05748d842307476dd86dfa14237838295cb5ec77",
+    "narHash": "sha256-e5bE9b420mymOLJo5N5yltKTtRUQXeyRyURS5Xdje0g="
+  },
+  "luato": {
+    "owner": "litocpp",
+    "repo": "luato",
+    "rev": "df0c6f2d1cce2051b4711d36067619eda7933683",
+    "narHash": "sha256-XL1evcZbZJ2LfTi5T9UQ+4YBEw5YnDsGeY3IBS+Fs5U="
+  },
+  "licrypto": {
+    "owner": "litocpp",
+    "repo": "licrypto",
+    "rev": "1199a8fe2b119774a85adbd33043fc5ef7b20d3c",
+    "narHash": "sha256-9aeEoT7M3hIXWylKLy4wKXnomSQII+Bftd94kWNm5pw="
+  },
+  "zstd": {
+    "owner": "facebook",
+    "repo": "zstd",
+    "rev": "f8745da6ff1ad1e7bab384bd1f9d742439278e99",
+    "narHash": "sha256-tNFWIT9ydfozB8dWcmTMuZLCQmQudTFJIkSr0aG7S44="
+  }
+}
diff --git a/pkgs/by-name/li/lito/package.nix b/pkgs/by-name/li/lito/package.nix
new file mode 100644
index 000000000000..a5f5a887e390
--- /dev/null
+++ b/pkgs/by-name/li/lito/package.nix
@@ -0,0 +1,110 @@
+{
+  lib,
+  llvmPackages_22,
+  fetchFromGitHub,
+  fetchzip,
+  cmake,
+  ninja,
+  makeWrapper,
+  versionCheckHook,
+  zstd,
+  openssl,
+  glibc,
+}:
+
+let
+  llvmPackages = llvmPackages_22;
+
+  # deps.json is copied from upstream
+  deps = lib.mapAttrs (
+    _: dep:
+    fetchFromGitHub {
+      inherit (dep) owner repo rev;
+      hash = dep.narHash;
+    }
+  ) (builtins.fromJSON (builtins.readFile ./deps.json));
+
+  fetchContentSources = deps // {
+    lua = fetchzip {
+      url = "https://www.lua.org/ftp/lua-5.5.1.tar.gz";
+      hash = "sha256-vb3Nt5dMPL/G6L1MmJPGQnQT3F8p6iK6Gu2F/cG00ho=";
+    };
+  };
+in
+
+llvmPackages.libcxxStdenv.mkDerivation (finalAttrs: {
+  pname = "lito";
+  version = "0.8.8";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "litocpp";
+    repo = "lito";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-3JIy3fFxzuUmqW0QmttWIAN2UvxtxxHs1GeanAm8HVo=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+    makeWrapper
+    llvmPackages.lld
+  ];
+
+  buildInputs = [
+    zstd
+    openssl
+  ];
+
+  cmakeFlags = [
+    # cmake can't find these through the wrapper and LTO needs them
+    (lib.cmakeFeature "CMAKE_CXX_COMPILER_AR" "${llvmPackages.llvm}/bin/llvm-ar")
+    (lib.cmakeFeature "CMAKE_C_COMPILER_AR" "${llvmPackages.llvm}/bin/llvm-ar")
+    (lib.cmakeFeature "CMAKE_CXX_COMPILER_RANLIB" "${llvmPackages.llvm}/bin/llvm-ranlib")
+    (lib.cmakeFeature "CMAKE_C_COMPILER_RANLIB" "${llvmPackages.llvm}/bin/llvm-ranlib")
+    # clang-scan-deps ignores the wrapper's flags, so it can't find libc++/glibc headers
+    (lib.cmakeFeature "CMAKE_CXX_STANDARD_INCLUDE_DIRECTORIES" (
+      lib.concatStringsSep ";" [
+        "${lib.getDev llvmPackages.libcxx}/include/c++/v1"
+        "${lib.getDev llvmPackages.libcxx}/include"
+        "${lib.getDev glibc}/include"
+      ]
+    ))
+  ]
+  ++ lib.mapAttrsToList (
+    name: src: lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_${lib.toUpper name}" "${src}"
+  ) fetchContentSources;
+
+  # lito looks up clang++, lld and llvm tools in PATH
+  postInstall = ''
+    wrapProgram $out/bin/lito \
+      --prefix PATH : ${
+        lib.makeBinPath [
+          llvmPackages.clang
+          llvmPackages.lld
+          llvmPackages.llvm
+        ]
+      }
+  '';
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  # without this rstd fails: "using declaration referring to 'openat' ... cannot be exported"
+  env.NIX_CFLAGS_COMPILE = "-U_FORTIFY_SOURCE -D_FORTIFY_SOURCE=0";
+
+  meta = {
+    description = "Module-first C++ builder and package manager";
+    homepage = "https://litocpp.org/";
+    changelog = "https://github.com/litocpp/lito/releases/tag/v${finalAttrs.version}";
+    license = with lib.licenses; [
+      mit
+      asl20
+    ];
+    mainProgram = "lito";
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ samirbgno ];
+  };
+})
