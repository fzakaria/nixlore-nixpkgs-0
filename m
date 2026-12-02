From: "jaoleal" <jgleal@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] florestad: init at 0.10.0
Date: Wed, 02 Dec 2026 10:36:01 +0000
Message-ID: <596547.patch.e9f0561d75d0@nixpkgs.nixlore.dev>
In-Reply-To: <596547@nixpkgs.nixlore.dev>
References: <596547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596547/commits/e9f0561d75d053ac6dd8c252296512d58fd37329
X-GitHub-Login: jaoleal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/getfloresta/Floresta/releases/tag/v0.10.0

Assisted-by: Claude Code (Claude Opus 5, claude-opus-5[1m])
---
 pkgs/by-name/fl/florestad/package.nix | 76 +++++++++++++++++++++++++++
 1 file changed, 76 insertions(+)
 create mode 100644 pkgs/by-name/fl/florestad/package.nix

diff --git a/pkgs/by-name/fl/florestad/package.nix b/pkgs/by-name/fl/florestad/package.nix
new file mode 100644
index 000000000000..a9c5f2e7a9a9
--- /dev/null
+++ b/pkgs/by-name/fl/florestad/package.nix
@@ -0,0 +1,76 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  boost,
+  cmake,
+  pkg-config,
+  versionCheckHook,
+  zstd,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "florestad";
+  version = "0.10.0";
+
+  src = fetchFromGitHub {
+    owner = "getfloresta";
+    repo = "Floresta";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-gsWYRqOHrCD5G5xdlQnfUpKvZNcHDUHiuayLof03wNE=";
+  };
+
+  cargoHash = "sha256-MeTrPoJVgoaSaNGq5RuZUAtmCY7/8gMUKmcclFZ+Y5U=";
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
+    # libbitcoinkernel-sys compiles the Bitcoin Core kernel it vendors
+    cmake
+    # zstd-sys, a dev-dependency of the chain, wire and electrum crates, probes
+    # for a system libzstd when the test build pulls it in
+    pkg-config
+  ];
+
+  buildInputs = [
+    boost
+    zstd
+  ];
+
+  # Bitcoin Core looks Boost up in CMake config mode. Cargo runs CMake itself,
+  # so the cmake setup hook's search path never reaches it.
+  env.CMAKE_PREFIX_PATH = "${lib.getDev boost}";
+
+  cargoBuildFlags = [ "--package=florestad" ];
+
+  # Keep florestad in the test selection: it turns on floresta-rpc's `async` feature,
+  # which compiles out the floresta-rpc tests that spawn target/{release,debug}/florestad,
+  # a path that does not exist under rustPlatform's --target layout (getfloresta/Floresta#1460).
+  cargoTestFlags = [
+    "--workspace"
+    # bin/floresta-cli/src/main.rs asserts that floresta-rpc's `async` feature
+    # is off, and sharing a cargo invocation with florestad unifies features
+    # and turns it on. The floresta-cli package builds that binary on its own.
+    "--exclude=floresta-cli"
+    # cargo-fuzz harness, built by `cargo fuzz` on a nightly toolchain
+    "--exclude=floresta-fuzz"
+  ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Lightweight and embeddable Bitcoin full node using Utreexo";
+    homepage = "https://github.com/getfloresta/Floresta";
+    changelog = "https://github.com/getfloresta/Floresta/releases/tag/v${finalAttrs.version}";
+    license = with lib.licenses; [
+      mit
+      asl20
+    ];
+    maintainers = with lib.maintainers; [ jaoleal ];
+    mainProgram = "florestad";
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+  };
+})
