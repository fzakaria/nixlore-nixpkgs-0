From: "Sebastian Friedrich" <35170732+sebfried@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] buzz-cli: init at 0.1.0-unstable-2026-08-27
Date: Tue, 04 Aug 2026 23:55:36 +0000
Message-ID: <549341.patch.cedeaa030b5b@nixpkgs.nixlore.dev>
In-Reply-To: <549341@nixpkgs.nixlore.dev>
References: <549341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549341/commits/cedeaa030b5b68a7b6ac66ec3f3fc4374cd8fbfc
X-GitHub-Login: sebfried
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (gpt-5.6-sol)
---
 pkgs/by-name/bu/buzz-cli/package.nix | 49 ++++++++++++++++++++++++++++
 1 file changed, 49 insertions(+)
 create mode 100644 pkgs/by-name/bu/buzz-cli/package.nix

diff --git a/pkgs/by-name/bu/buzz-cli/package.nix b/pkgs/by-name/bu/buzz-cli/package.nix
new file mode 100644
index 000000000000..a320b4990a03
--- /dev/null
+++ b/pkgs/by-name/bu/buzz-cli/package.nix
@@ -0,0 +1,49 @@
+{
+  cacert,
+  fetchFromGitHub,
+  lib,
+  rustPlatform,
+  stdenv,
+}:
+
+rustPlatform.buildRustPackage {
+  pname = "buzz-cli";
+  version = "0.1.0-unstable-2026-08-27";
+  __structuredAttrs = true;
+  __darwinAllowLocalNetworking = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "block";
+    repo = "buzz";
+    rev = "0808ab485c39c3c12ef02af2188c65a5145eb99d";
+    hash = "sha256-+vYRX6yZmyWxtpcaQj62ujmcG2uwo3fdaX5Oo6Q1jEE=";
+  };
+
+  cargoHash = "sha256-y067FJWvsJAe6mvtnLPSW1YK0/gcBrKuZX45OCO8/2U=";
+  cargoBuildFlags = [ "--package=buzz-cli" ];
+  cargoTestFlags = [ "--package=buzz-cli" ];
+
+  # reqwest initializes its rustls client in tests and needs a CA bundle.
+  nativeCheckInputs = [ cacert ];
+
+  env = lib.optionalAttrs (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64) {
+    # Avoid nondeterministic LC_UUIDs emitted by ld64 on arm64.
+    RUSTFLAGS = "-C link-arg=-Wl,-no_uuid";
+  };
+
+  preBuild = ''
+    # Remap transient Nix build paths for reproducible output.
+    export RUSTFLAGS="--remap-path-prefix=$NIX_BUILD_TOP=/build ''${RUSTFLAGS:-}"
+    export NIX_CFLAGS_COMPILE="-ffile-prefix-map=$NIX_BUILD_TOP=/build ''${NIX_CFLAGS_COMPILE:-}"
+  '';
+
+  meta = {
+    description = "Agent-first CLI for Buzz relay";
+    homepage = "https://github.com/block/buzz";
+    license = lib.licenses.asl20;
+    mainProgram = "buzz";
+    maintainers = [ lib.maintainers.sebfried ];
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+  };
+}
