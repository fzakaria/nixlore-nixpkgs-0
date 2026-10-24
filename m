From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] rustPlatform.cargoSetupHook: fix linking for wasm targets
Date: Sat, 24 Oct 2026 17:47:36 +0000
Message-ID: <578407.patch.8a8734c45c15@nixpkgs.nixlore.dev>
In-Reply-To: <578407@nixpkgs.nixlore.dev>
References: <578407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578407/commits/8a8734c45c15f34552df3dae8a415b896b2195fa
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Before this change, a Rust package for a wasm target, for example `pkgsCross.wasi32`, did not link:

- rustc cannot find the linker flavor from the `-cc` suffix of the wrapper. It uses the wasm default, a bare `wasm-lld` flavor, and clang does not accept `-flavor`. Set `-Clinker-flavor=gcc`.
- The wasip1 target uses the self-contained linker by default. The rustc in nixpkgs does not supply it. Set `-Clink-self-contained=no`.
- The target spec gives clang `--target=wasm32-wasip1`. The wrapper triple is `wasm32-unknown-wasip1`, thus clang does not find the wrapper linker and runs a bare `wasm-ld`. Clang uses the last `--target`, thus add the wrapper triple as a link argument.

The flags apply only to wasm targets. Other derivations do not change.

Add `passthru.tests.testWasi` to `cargoSetupHook`.

Assisted-by: Claude:claude-opus-5-5
Claude-Session: https://claude.ai/code/session_015HBu8nx6hF1s4JaR6hhLHk
---
 pkgs/build-support/rust/hooks/default.nix      | 12 ++++++++++++
 pkgs/build-support/rust/hooks/test/default.nix |  3 ++-
 2 files changed, 14 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/rust/hooks/default.nix b/pkgs/build-support/rust/hooks/default.nix
index d17c6c0b4a12..eac9272cb47e 100644
--- a/pkgs/build-support/rust/hooks/default.nix
+++ b/pkgs/build-support/rust/hooks/default.nix
@@ -92,6 +92,16 @@
                 ''"-Ctarget-feature=${if stdenv.targetPlatform.isStatic then "+" else "-"}crt-static"''
               ]
               ++ lib.optional (!stdenv.targetPlatform.isx86_32) ''"-Cforce-frame-pointers=yes"''
+              # rustc cannot infer the flavor from the `-cc` suffix and
+              # falls back to the wasm default of a bare `wasm-ld`. The
+              # target spec gives clang the LLVM triple, which can differ
+              # from the wrapper triple. Then clang does not find the
+              # wrapper linker. Clang uses the last `--target`.
+              ++ lib.optionals stdenv.targetPlatform.isWasm [
+                ''"-Clinker-flavor=gcc"''
+                ''"-Clink-self-contained=no"''
+                ''"-Clink-arg=--target=${stdenv.targetPlatform.config}"''
+              ]
             )
           } ]
         ''
@@ -108,6 +118,8 @@
       test = tests.rust-hooks.cargoSetupHook;
       ${if stdenv.hostPlatform.isLinux then "testCross" else null} =
         pkgsCross.riscv64.tests.rust-hooks.cargoSetupHook;
+      ${if stdenv.hostPlatform.isLinux then "testWasi" else null} =
+        pkgsCross.wasi32.tests.rust-hooks.cargoSetupHook;
     };
     meta.license = lib.licenses.mit;
   } ./cargo-setup-hook.sh;
diff --git a/pkgs/build-support/rust/hooks/test/default.nix b/pkgs/build-support/rust/hooks/test/default.nix
index 505c3edd577a..21566833c648 100644
--- a/pkgs/build-support/rust/hooks/test/default.nix
+++ b/pkgs/build-support/rust/hooks/test/default.nix
@@ -1,4 +1,5 @@
 {
+  lib,
   rustPlatform,
   stdenv,
   cargo,
@@ -22,7 +23,7 @@
     '';
     installPhase = ''
       mkdir -p $out/bin
-      mv target/${stdenv.hostPlatform.rust.cargoShortTarget}/release/hello $out/bin/
+      mv target/${stdenv.hostPlatform.rust.cargoShortTarget}/release/hello${lib.optionalString stdenv.hostPlatform.isWasm ".wasm"} $out/bin/
     '';
   };
 
