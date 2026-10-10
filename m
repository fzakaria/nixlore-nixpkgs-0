From: "Frederic Ruget" <fred@atlant.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] yb: 0.4.2 -> 0.5.2
Date: Sat, 10 Oct 2026 03:29:15 +0000
Message-ID: <572336.patch.b1f410984daf@nixpkgs.nixlore.dev>
In-Reply-To: <572336@nixpkgs.nixlore.dev>
References: <572336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572336/commits/b1f410984daf9a88b3a125f64f24e73a8aef4a24
X-GitHub-Login: douzebis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/douzebis/yb/blob/v0.5.2/CHANGELOG.md

0.5.0 moved the tier-2 test suites from test targets to binaries of the
yb-piv-harness crate, so the harness derivation changes with the bump
(the previous one cannot build any 0.5.x release):

- ybPivHarnessTests uses the default build and install phases (no custom
  buildPhase or installPhase, no find), as suggested in the review of
  the previous update, and reuses the package's cargoDeps.
- rustPlatform.bindgenHook instead of hand-set LIBCLANG_PATH and
  BINDGEN_EXTRA_CLANG_ARGS.
- The test fixtures are embedded at compile time (include_str! in
  yb-core) instead of read from the source tree at run time:
  testFixtures and YB_FIXTURE_DIR are gone, here and in
  nixos/tests/all-tests.nix.
- nixosTests.yb passes --test-threads=1 (the test binaries use
  libtest-mimic, which does not read RUST_TEST_THREADS).
- meta.changelog points to CHANGELOG.md at src.rev; updated
  longDescription.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 nixos/tests/all-tests.nix      |   2 +-
 nixos/tests/yb.nix             |  10 +--
 pkgs/by-name/yb/yb/package.nix | 111 ++++++++++++---------------------
 3 files changed, 42 insertions(+), 81 deletions(-)

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index e39df448088c..9743b4af90d4 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -2094,7 +2094,7 @@ in
   xterm = runTest ./xterm.nix;
   xxh = runTest ./xxh.nix;
   yarr = runTest ./yarr.nix;
-  yb = pkgs.callPackage ./yb.nix { inherit (pkgs.yb.passthru) ybPivHarnessTests testFixtures; };
+  yb = pkgs.callPackage ./yb.nix { inherit (pkgs.yb.passthru) ybPivHarnessTests; };
   ydotool = import ./ydotool.nix {
     inherit lib runTest;
   };
diff --git a/nixos/tests/yb.nix b/nixos/tests/yb.nix
index 696ee8170ab8..3f6f765755d1 100644
--- a/nixos/tests/yb.nix
+++ b/nixos/tests/yb.nix
@@ -2,7 +2,6 @@
   lib,
   pkgs,
   ybPivHarnessTests,
-  testFixtures,
 }:
 
 pkgs.testers.nixosTest {
@@ -33,19 +32,14 @@ pkgs.testers.nixosTest {
     # Tier-2: virtual smart card PIV tests (each test gets a fresh
     # RAM-backed card via vsmartcard-vpcd). Serialised to avoid
     # concurrent vpcd connections.
-    out = machine.succeed("RUST_TEST_THREADS=1 hardware_piv_tests 2>&1")
+    out = machine.succeed("hardware_piv_tests --test-threads=1 2>&1")
     print(out)
     if "test result: ok" not in out:
       raise Exception("hardware_piv_tests failed:\n" + out)
 
     # Tier-2: CLI subprocess tests against the Nix-built yb binary.
-    # YB_FIXTURE_DIR points to fixtures in the nix store (the build-sandbox
-    # path baked into CARGO_MANIFEST_DIR is gone at VM runtime).
     out = machine.succeed(
-      "RUST_TEST_THREADS=1"
-      + " YB_BIN=${pkgs.yb}/bin/yb"
-      + " YB_FIXTURE_DIR=${testFixtures}"
-      + " yb_cli_tests 2>&1"
+      "YB_BIN=${pkgs.yb}/bin/yb yb_cli_tests --test-threads=1 2>&1"
     )
     print(out)
     if "test result: ok" not in out:
diff --git a/pkgs/by-name/yb/yb/package.nix b/pkgs/by-name/yb/yb/package.nix
index 68e8847c714d..ce02f7d3e1c4 100644
--- a/pkgs/by-name/yb/yb/package.nix
+++ b/pkgs/by-name/yb/yb/package.nix
@@ -6,8 +6,6 @@
   versionCheckHook,
   pcsclite,
   pkg-config,
-  runCommand,
-  llvmPackages,
   nix-update-script,
   nixosTests,
   stdenv,
@@ -15,18 +13,18 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "yb";
-  version = "0.4.2";
+  version = "0.5.2";
 
   src = fetchFromGitHub {
     owner = "douzebis";
     repo = "yb";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-gX9s1R/75ipaPJFPTBMR2riIxMmw1KfuURx2Up6ovOM=";
+    hash = "sha256-orxQvETUKfSqV1d4vQzvOpCaHP8d7BWZyqBoVl8kVVg=";
   };
 
   cargoRoot = "rust";
 
-  cargoHash = "sha256-J91BH0eXuTtGZCSWWLYGM5KHtBjczD1Qu5PxIXAnFRI=";
+  cargoHash = "sha256-7jwkoMtWcD9RtGbJrmKQv4yUN9z+5DgdtZEUDA3MWCQ=";
 
   # Build and test only the yb crate (not the yb-piv-harness test harness,
   # which requires a virtual smart card and runs in the NixOS VM test below).
@@ -78,81 +76,50 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ];
   doInstallCheck = true;
 
-  passthru =
-    let
-      # Fixture files needed by yb_cli_tests at VM runtime. rustPlatform vendors
-      # the entire workspace but strips non-Rust files, so the compile-time
-      # CARGO_MANIFEST_DIR path for fixtures is gone at VM time. We ship them as
-      # a separate store path and inject YB_FIXTURE_DIR in the testScript.
-      testFixtures = runCommand "yb-test-fixtures" { } ''
-        mkdir -p $out
-        cp ${finalAttrs.src}/rust/yb-core/tests/fixtures/with_key.yaml $out/with_key.yaml
-        cp ${finalAttrs.src}/rust/yb-core/tests/fixtures/default.yaml  $out/default.yaml
-      '';
-
-      # Compile the harness test binaries (--no-run: compiled but not executed
-      # here; the testScript in tests.nix invokes them directly).
-      ybPivHarnessTests = rustPlatform.buildRustPackage {
-        pname = "yb-piv-harness-tests";
-        inherit (finalAttrs)
-          version
-          src
-          cargoRoot
-          cargoHash
-          ;
-
-        buildAndTestSubdir = "rust";
-
-        nativeBuildInputs = [
-          pkg-config
-          llvmPackages.libclang
-        ];
-        buildInputs = lib.optionals stdenv.hostPlatform.isLinux [ pcsclite ];
-
-        env = {
-          LIBCLANG_PATH = "${llvmPackages.libclang.lib}/lib";
-          BINDGEN_EXTRA_CLANG_ARGS = "-I${llvmPackages.libclang.lib}/lib/clang/${lib.versions.major llvmPackages.release_version}/include";
-        };
-
-        # Skip the normal build — we only want the test binaries.
-        buildPhase = ''
-          (cd rust && cargo test --no-run \
-            -p yb-piv-harness --features integration-tests \
-            --offline --release)
-        '';
-
-        doCheck = false;
-
-        installPhase = ''
-          mkdir -p $out/bin
-          (cd rust && for name in hardware_piv_tests yb_cli_tests; do
-            bin=$(find target/release/deps -maxdepth 1 -name "$name-*" ! -name "*.d" -type f)
-            if [ -z "$bin" ] || [ ! -f "$bin" ]; then
-              echo "ERROR: could not find $name binary" >&2
-              exit 1
-            fi
-            cp "$bin" $out/bin/$name
-          done)
-        '';
-      };
-    in
-    {
-      inherit ybPivHarnessTests testFixtures;
-      tests.integration = nixosTests.yb;
-      updateScript = nix-update-script { };
+  passthru = {
+    # The tier-2 test binaries (hardware_piv_tests, yb_cli_tests), run by the
+    # NixOS VM test against a virtual smart card.  They reuse this package's
+    # source and vendored dependencies.
+    ybPivHarnessTests = rustPlatform.buildRustPackage {
+      pname = "yb-piv-harness-tests";
+      inherit (finalAttrs)
+        version
+        src
+        cargoRoot
+        cargoDeps
+        ;
+
+      buildAndTestSubdir = "rust/yb-piv-harness";
+      cargoBuildFlags = [
+        "--features"
+        "integration-tests"
+      ];
+
+      nativeBuildInputs = [
+        pkg-config
+        # littlefs2-sys (under piv-authenticator) runs bindgen.
+        rustPlatform.bindgenHook
+      ];
+      buildInputs = lib.optionals stdenv.hostPlatform.isLinux [ pcsclite ];
+
+      doCheck = false;
     };
+    tests.integration = nixosTests.yb;
+    updateScript = nix-update-script { };
+  };
 
   meta = {
     description = "Secure blob storage on a YubiKey";
     longDescription = ''
       Command-line tool for storing encrypted binary blobs on a YubiKey using
-      the PIV application. Uses hybrid encryption (ECDH + AES-256-GCM) with
-      hardware-backed keys, supports PIN-protected management key setup
-      (--protect), glob-pattern blob listing, and shell completions for bash,
-      zsh, and fish.
+      the PIV application. Blobs are encrypted with ECDH (the private key
+      never leaves the YubiKey) and AES-256-GCM, and signed. Includes a
+      guided setup (yb format), a health report of the YubiKey and the store
+      (yb fsck), management key rotation, glob-pattern blob selection, and
+      shell completions for bash, zsh, and fish.
     '';
     homepage = "https://github.com/douzebis/yb";
-    changelog = "https://github.com/douzebis/yb/releases/tag/v${finalAttrs.version}";
+    changelog = "https://github.com/douzebis/yb/blob/${finalAttrs.src.rev}/CHANGELOG.md";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ douzebis ];
     mainProgram = "yb";
