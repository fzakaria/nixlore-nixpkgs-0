From: "Evan Porter" <evanwporter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] slang-server: init at 0.2.10
Date: Tue, 11 Aug 2026 23:40:35 +0000
Message-ID: <551676.patch.05a11d30d645@nixpkgs.nixlore.dev>
In-Reply-To: <551676@nixpkgs.nixlore.dev>
References: <551676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551676/commits/05a11d30d6452e98948031a2aaa3919b6cdf73cc
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

desc

deformat

package

fix

all unix platforms
---
 pkgs/by-name/sl/slang-server/package.nix | 88 ++++++++++++++++++++++++
 1 file changed, 88 insertions(+)
 create mode 100644 pkgs/by-name/sl/slang-server/package.nix

diff --git a/pkgs/by-name/sl/slang-server/package.nix b/pkgs/by-name/sl/slang-server/package.nix
new file mode 100644
index 000000000000..7a0cec877e9d
--- /dev/null
+++ b/pkgs/by-name/sl/slang-server/package.nix
@@ -0,0 +1,88 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+
+  # nativeBuildInputs
+  clang-tools,
+  cmake,
+  ninja,
+  pkg-config,
+  python3,
+
+  # buildInputs
+  openssl,
+  zlib,
+  fmt,
+  boost,
+  tomlplusplus,
+
+  # tests
+  versionCheckHook,
+
+  # passthru
+  nix-update-script,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "slang-server";
+  version = "0.2.10";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "hudson-trading";
+    repo = "slang-server";
+    tag = "v${finalAttrs.version}";
+    # slang-server vendors its dependencies via submodules
+    fetchSubmodules = true;
+    hash = "sha256-hyKiEtUpLkXYbwh9KKDc26EgZbC1bvf0hV5tM8p5vVU=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+    pkg-config
+    python3
+  ]
+  ++ lib.optionals stdenv.cc.isClang [
+    # Pick up the `clang-scan-deps` wrapper for CMake; see:
+    # https://github.com/NixOS/nixpkgs/issues/452260
+    clang-tools
+  ];
+
+  buildInputs = [
+    boost
+    fmt
+    openssl
+    tomlplusplus
+    zlib
+  ];
+
+  cmakeFlags = [
+    (lib.cmakeBool "SLANG_SERVER_INCLUDE_TESTS" false)
+    (lib.cmakeBool "SLANG_INCLUDE_TESTS" false)
+    (lib.cmakeBool "SLANG_USE_MIMALLOC" false)
+    (lib.cmakeBool "SLANG_USE_SYSTEM_BOOST" true)
+    (lib.cmakeBool "SLANG_SERVER_USE_SYSTEM_FMT" true)
+  ];
+
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  doInstallCheck = true;
+
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "SystemVerilog language server";
+    homepage = "https://github.com/hudson-trading/slang-server";
+    changelog = "https://github.com/hudson-trading/slang-server/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.evanwporter ];
+    platforms = lib.platforms.unix;
+    mainProgram = "slang-server";
+  };
+})
