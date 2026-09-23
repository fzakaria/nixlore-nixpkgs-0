From: "Josh Hoffer" <jhoffer@sansorgan.es>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] rustPlatform: Select explicit compiler linker drivers
Date: Wed, 23 Sep 2026 23:58:45 +0000
Message-ID: <566361.patch.76363e9025e4@nixpkgs.nixlore.dev>
In-Reply-To: <566361@nixpkgs.nixlore.dev>
References: <566361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566361/commits/76363e9025e4706ac02f2d70085678a7ea3eeb46
X-GitHub-Login: Princemachiavelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

rustc infers whether a configured linker is a compiler driver from its executable name. It recognizes GCC and Clang names, but a target-prefixed "cc" is ambiguous.

For targets such as aarch64-unknown-none, that ambiguity leaves the target rust-lld defaults in effect. rustc then passes direct-linker flags such as "-flavor" to GCC. Select the GCC or Clang wrapper explicitly and add a bare-metal cross-link regression test.

Rust linker inference:
https://github.com/rust-lang/rust/blob/48a229ceaefd4985c50990b14116b6d856af0985/compiler/rustc_target/src/spec/mod.rs#L286-L345

AArch64 target defaults:
https://github.com/rust-lang/rust/blob/48a229ceaefd4985c50990b14116b6d856af0985/compiler/rustc_target/src/spec/targets/aarch64_unknown_none.rs#L13-L25

Assisted-by: OpenAI Codex (GPT-5)
---
 pkgs/build-support/rust/hooks/default.nix     | 18 +++++++++++++--
 .../build-support/rust/hooks/test/default.nix | 22 +++++++++++++++++++
 .../test/example-rust-project/Cargo.toml      |  8 +++++++
 .../example-rust-project/src/bin/no_std.rs    | 14 ++++++++++++
 .../test/example-rust-project/src/lib.rs      |  2 ++
 5 files changed, 62 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/build-support/rust/hooks/test/example-rust-project/src/bin/no_std.rs

diff --git a/pkgs/build-support/rust/hooks/default.nix b/pkgs/build-support/rust/hooks/default.nix
index d57f1b09c40a..b723785cb749 100644
--- a/pkgs/build-support/rust/hooks/default.nix
+++ b/pkgs/build-support/rust/hooks/default.nix
@@ -16,6 +16,18 @@
   tests,
   pkgsCross,
 }:
+let
+  linkerFor =
+    cc:
+    "${cc}/bin/${cc.targetPrefix}${
+      if cc.isGNU or false then
+        "gcc"
+      else if cc.isClang or false then
+        "clang"
+      else
+        "cc"
+    }";
+in
 {
   cargoBuildHook = makeSetupHook {
     name = "cargo-build-hook.sh";
@@ -85,7 +97,7 @@
       cargoConfig =
         lib.optionalString (stdenv.hostPlatform.config != stdenv.targetPlatform.config) ''
           [target."${stdenv.targetPlatform.rust.rustcTarget}"]
-          "linker" = "${pkgsTargetTarget.stdenv.cc}/bin/${pkgsTargetTarget.stdenv.cc.targetPrefix}cc"
+          "linker" = "${linkerFor pkgsTargetTarget.stdenv.cc}"
           "rustflags" = [ ${
             lib.concatStringsSep ", " (
               [
@@ -97,7 +109,7 @@
         ''
         + ''
           [target."${stdenv.hostPlatform.rust.rustcTarget}"]
-          "linker" = "${stdenv.cc}/bin/${stdenv.cc.targetPrefix}cc"
+          "linker" = "${linkerFor stdenv.cc}"
           "rustflags" = [ ${
             lib.optionalString (!stdenv.hostPlatform.isx86_32) ''"-Cforce-frame-pointers=yes"''
           } ]
@@ -108,6 +120,8 @@
       test = tests.rust-hooks.cargoSetupHook;
       ${if stdenv.hostPlatform.isLinux then "testCross" else null} =
         pkgsCross.riscv64.tests.rust-hooks.cargoSetupHook;
+      ${if stdenv.hostPlatform.isLinux then "testAarch64Embedded" else null} =
+        pkgsCross.aarch64-embedded.tests.rust-hooks.cargoSetupHookNoStd;
     };
     meta.license = lib.licenses.mit;
   } ./cargo-setup-hook.sh;
diff --git a/pkgs/build-support/rust/hooks/test/default.nix b/pkgs/build-support/rust/hooks/test/default.nix
index 505c3edd577a..8d667596a8d2 100644
--- a/pkgs/build-support/rust/hooks/test/default.nix
+++ b/pkgs/build-support/rust/hooks/test/default.nix
@@ -101,4 +101,26 @@
     cargoCheckType = "release";
     doCheck = true;
   };
+
+  cargoSetupHookNoStd = stdenv.mkDerivation {
+    name = "test-cargoSetupHook-no-std";
+    src = ./example-rust-project;
+    cargoVendorDir = "hello";
+    nativeBuildInputs = [
+      rustPlatform.cargoSetupHook
+      cargo
+    ];
+    env.RUSTFLAGS = "-C link-arg=-nostartfiles";
+    buildPhase = ''
+      cargo build \
+        --profile release \
+        --target ${stdenv.hostPlatform.rust.rustcTarget} \
+        --features no-std-test \
+        --bin no_std
+    '';
+    installPhase = ''
+      mkdir -p $out/bin
+      mv target/${stdenv.hostPlatform.rust.cargoShortTarget}/release/no_std $out/bin/
+    '';
+  };
 }
diff --git a/pkgs/build-support/rust/hooks/test/example-rust-project/Cargo.toml b/pkgs/build-support/rust/hooks/test/example-rust-project/Cargo.toml
index fe619478a68c..f615f1d0634d 100644
--- a/pkgs/build-support/rust/hooks/test/example-rust-project/Cargo.toml
+++ b/pkgs/build-support/rust/hooks/test/example-rust-project/Cargo.toml
@@ -4,3 +4,11 @@ version = "0.1.0"
 edition = "2021"
 
 [dependencies]
+
+[features]
+no-std-test = []
+
+[[bin]]
+name = "no_std"
+path = "src/bin/no_std.rs"
+required-features = [ "no-std-test" ]
diff --git a/pkgs/build-support/rust/hooks/test/example-rust-project/src/bin/no_std.rs b/pkgs/build-support/rust/hooks/test/example-rust-project/src/bin/no_std.rs
new file mode 100644
index 000000000000..b989aa9e7bb9
--- /dev/null
+++ b/pkgs/build-support/rust/hooks/test/example-rust-project/src/bin/no_std.rs
@@ -0,0 +1,14 @@
+#![no_main]
+#![no_std]
+
+use core::panic::PanicInfo;
+
+#[panic_handler]
+fn panic(_info: &PanicInfo<'_>) -> ! {
+    loop {}
+}
+
+#[unsafe(no_mangle)]
+pub extern "C" fn _start() -> ! {
+    loop {}
+}
diff --git a/pkgs/build-support/rust/hooks/test/example-rust-project/src/lib.rs b/pkgs/build-support/rust/hooks/test/example-rust-project/src/lib.rs
index 152adf1c8a0a..363d74f5a183 100644
--- a/pkgs/build-support/rust/hooks/test/example-rust-project/src/lib.rs
+++ b/pkgs/build-support/rust/hooks/test/example-rust-project/src/lib.rs
@@ -1 +1,3 @@
+#![no_std]
+
 pub mod hello;
