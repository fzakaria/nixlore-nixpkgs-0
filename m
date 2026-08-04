From: =?utf-8?q?=F0=9D=91=B7=F0=9D=92=89=F0=9D=92=8A=F0=9D=92=8D=F0=9D=92=90?= =?utf-8?q?=F0=9D=92=84=F0=9D=92=82=F0=9D=92=8D=F0=9D=92=9A=F0=9D=92=94?= =?utf-8?q?=F0=9D=92=95?= <regime_skylark.0y@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kache: init at 0.15.1
Date: Tue, 04 Aug 2026 21:59:35 +0000
Message-ID: <549316.patch.75103fed80be@nixpkgs.nixlore.dev>
In-Reply-To: <549316@nixpkgs.nixlore.dev>
References: <549316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549316/commits/75103fed80be328a9cf488aab958a1d5014842f2
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/kache/package.nix | 66 +++++++++++++++++++++++++++++++
 1 file changed, 66 insertions(+)
 create mode 100644 pkgs/by-name/ka/kache/package.nix

diff --git a/pkgs/by-name/ka/kache/package.nix b/pkgs/by-name/ka/kache/package.nix
new file mode 100644
index 000000000000..7ad84e05b515
--- /dev/null
+++ b/pkgs/by-name/ka/kache/package.nix
@@ -0,0 +1,66 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  cacert,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "kache";
+  version = "0.15.1";
+  __structuredAttrs = true;
+  doCheck = true;
+
+  src = fetchFromGitHub {
+    owner = "kunobi-ninja";
+    repo = "kache";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-foSH+N/EhZFbEPD1yFbZDzxv+B2Q7IVEJA0Q4BPsRVQ=";
+  };
+
+  cargoHash = "sha256-BnwKnStmG+pqeE06BbD1VwrNFGKd+dX8GhFez5F+1Kc=";
+
+  # cargo-auditable takes over the RUSTC_WRAPPER slot to collect the
+  # dependency tree, which prevents kache from being invoked as its own
+  # rustc-wrapper in the integration tests.
+  auditable = false;
+
+  postPatch = ''
+    # Cargo exports CARGO_BUILD_TARGET to test binaries. The integration
+    # tests build a native bootstrap binary themselves, so remove the
+    # package target from that child Cargo invocation.
+      substituteInPlace tests/common/mod.rs \
+        --replace-fail \
+          '.env_remove("CARGO_BUILD_RUSTC_WRAPPER")' \
+          '.env_remove("CARGO_BUILD_RUSTC_WRAPPER")
+        .env_remove("CARGO_BUILD_TARGET")'
+      substituteInPlace tests/custom_harness_test.rs \
+        --replace-fail \
+          '.env("CARGO_INCREMENTAL", "0")' \
+          '.env("CARGO_INCREMENTAL", "0")
+        .env_remove("CARGO_BUILD_TARGET")'
+  '';
+
+  # reqwest (rustls) loads system CA certificates while building a client
+  env.SSL_CERT_FILE = "${cacert}/etc/ssl/certs/ca-bundle.crt";
+
+  checkFlags = [
+    "--skip=test_exclude_from_indexing_sets_tmutil_xattr" # requires tmutil (Time Machine)
+    "--skip=test_wrapper_hello_world" # assumes a host-native Cargo target directory layout
+  ];
+
+  meta = {
+    description = "Zero-copy, content-addressed build cache for Rust, C/C++ and more, with S3 and shared-filesystem remotes";
+    longDescription = ''
+      Kache is a build cache system that acts as a RUSTC_WRAPPER for Rust and a compiler wrapper for C/C++.
+      It eliminates redundant compilation work through intelligent caching using content-addressed storage.
+      Supports S3, shared filesystem, and local storage backends.
+    '';
+    homepage = "https://kunobi.ninja/docs/kache";
+    changelog = "https://github.com/kunobi-ninja/kache/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.asl20;
+    mainProgram = "kache";
+    maintainers = with lib.maintainers; [ philocalyst ];
+    platforms = lib.platforms.all;
+  };
+})
