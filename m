From: "kleinbem" <martin.kleinberger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] buzz-agent: init at 0.1.0-unstable-2026-10-03
Date: Fri, 02 Oct 2026 00:20:46 +0000
Message-ID: <569247.patch.7bf02fd23a9d@nixpkgs.nixlore.dev>
In-Reply-To: <569247@nixpkgs.nixlore.dev>
References: <569247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569247/commits/7bf02fd23a9d4f71ae7c4a95158cc90a84ce485a
X-GitHub-Login: kleinbem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: kleinbem <martin.kleinberger@gmail.com>
---
 pkgs/by-name/bu/buzz-agent/package.nix | 67 ++++++++++++++++++++++++++
 1 file changed, 67 insertions(+)
 create mode 100644 pkgs/by-name/bu/buzz-agent/package.nix

diff --git a/pkgs/by-name/bu/buzz-agent/package.nix b/pkgs/by-name/bu/buzz-agent/package.nix
new file mode 100644
index 000000000000..cfddd4c83c30
--- /dev/null
+++ b/pkgs/by-name/bu/buzz-agent/package.nix
@@ -0,0 +1,67 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  cacert,
+  stdenv,
+}:
+
+rustPlatform.buildRustPackage {
+  pname = "buzz-agent";
+  version = "0.1.0-unstable-2026-10-03";
+
+  __structuredAttrs = true;
+  __darwinAllowLocalNetworking = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "block";
+    repo = "buzz";
+    rev = "e982f70fba29cdaa9a8378f118a0e498537bd8db";
+    hash = "sha256-P64V50KiTBwDmsEZDpF+MDWztpqog+SI6s5wL+b6YtI=";
+  };
+
+  cargoHash = "sha256-9EwiWYHgvjt2l8q/QhgTU9LzNVevS1jwoQA4pZG+GAA=";
+
+  cargoBuildFlags = [
+    "--package=buzz-agent"
+    "--bin=buzz-agent"
+  ];
+
+  cargoTestFlags = [
+    "--package=buzz-agent"
+  ];
+
+  checkFlags = [
+    # Test executes the `buzz-agent` binary via `.env_clear()`, which strips `SSL_CERT_FILE`
+    # and fails TLS root initialization inside the Nix build sandbox.
+    "--skip=cli_signin_aliases_reuse_legacy_cache_without_runtime_configuration"
+  ];
+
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
+  postInstall = ''
+    # Remove test-only binaries if any were installed
+    rm -f $out/bin/fake-mcp $out/bin/lock-holder $out/bin/auth-worker
+  '';
+
+  meta = {
+    description = "Minimal, unbreakable ACP-compliant agent for the Buzz workspace";
+    homepage = "https://github.com/block/buzz";
+    license = lib.licenses.asl20;
+    mainProgram = "buzz-agent";
+    maintainers = with lib.maintainers; [ kleinbem ];
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+  };
+}
