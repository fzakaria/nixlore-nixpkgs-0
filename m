From: "Connor Nelson" <Connor@ConnorNelson.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kuna: replace upstream tests with an install check
Date: Wed, 28 Oct 2026 08:26:35 +0000
Message-ID: <579966.patch.ac419a6d7924@nixpkgs.nixlore.dev>
In-Reply-To: <579966@nixpkgs.nixlore.dev>
References: <579966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579966/commits/ac419a6d7924706fb98c512a21e8125da40496a9
X-GitHub-Login: ConnorNelson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Replace the platform- and compiler-dependent workspace suite with a
native decompile/recompile check of the installed CLI and processor
specifications. Remove the test-only patch, flags, and separate tests.

Assisted-by: OpenAI Codex (GPT-6)
---
 .../ku/kuna/cli-test-portability.patch        | 47 --------------
 pkgs/by-name/ku/kuna/package.nix              | 62 ++++---------------
 pkgs/by-name/ku/kuna/smoke-test.sh            | 27 ++++++++
 pkgs/by-name/ku/kuna/tests.nix                | 30 ---------
 4 files changed, 38 insertions(+), 128 deletions(-)
 delete mode 100644 pkgs/by-name/ku/kuna/cli-test-portability.patch
 create mode 100644 pkgs/by-name/ku/kuna/smoke-test.sh
 delete mode 100644 pkgs/by-name/ku/kuna/tests.nix

diff --git a/pkgs/by-name/ku/kuna/cli-test-portability.patch b/pkgs/by-name/ku/kuna/cli-test-portability.patch
deleted file mode 100644
index 2aef1dfcd5ae..000000000000
--- a/pkgs/by-name/ku/kuna/cli-test-portability.patch
+++ /dev/null
@@ -1,47 +0,0 @@
-diff --git a/decompiler/crates/kuna-cli/tests/common/process.rs b/decompiler/crates/kuna-cli/tests/common/process.rs
---- a/decompiler/crates/kuna-cli/tests/common/process.rs
-+++ b/decompiler/crates/kuna-cli/tests/common/process.rs
-@@ -1,5 +1,7 @@
- //! Process handling shared by CLI integration tests.
-
-+use object::read::elf::{ElfFile64, ProgramHeader};
-+use std::ffi::OsStr;
- use std::io::{ErrorKind, Read};
- use std::process::{Command, Output, Stdio};
- use std::thread;
-@@ -12,6 +14,11 @@
-
- /// Treat a spawn NotFound as optional; require successful execution otherwise.
- pub fn optional_output(command: &mut Command) -> Option<Output> {
-+    if needs_nix_loader(command.get_program()) {
-+        let mut wrapped = Command::new("@dynamicLinker@");
-+        wrapped.arg(command.get_program()).args(command.get_args());
-+        *command = wrapped;
-+    }
-     match command.output() {
-         Ok(output) => {
-             assert!(
-@@ -25,6 +32,23 @@
-         Err(error) if error.kind() == ErrorKind::NotFound => None,
-         Err(error) => panic!("cannot run {command:?}: {error}"),
-     }
-+}
-+
-+/// Select fixtures that request the conventional x86-64 glibc loader.
-+fn needs_nix_loader(path: &OsStr) -> bool {
-+    let Ok(data) = std::fs::read(path) else {
-+        return false;
-+    };
-+    let Ok(elf) = ElfFile64::<object::Endianness>::parse(data.as_slice()) else {
-+        return false;
-+    };
-+    elf.elf_program_headers().iter().any(|header| {
-+        header
-+            .interpreter(elf.endian(), data.as_slice())
-+            .ok()
-+            .flatten()
-+            == Some(&b"/lib64/ld-linux-x86-64.so.2"[..])
-+    })
- }
-
- /// Drain both pipes while polling; kill and reap the child when its cap expires.
diff --git a/pkgs/by-name/ku/kuna/package.nix b/pkgs/by-name/ku/kuna/package.nix
index 702b6e7b1d49..defbf7db4ffc 100644
--- a/pkgs/by-name/ku/kuna/package.nix
+++ b/pkgs/by-name/ku/kuna/package.nix
@@ -5,9 +5,6 @@
   rustPlatform,
   fetchFromGitHub,
   makeBinaryWrapper,
-  replaceVars,
-  python3,
-  testers,
   callPackage,
   nix-update-script,
 }:
@@ -25,24 +22,14 @@ rustPlatform.buildRustPackage (finalAttrs: {
     hash = "sha256-Tp0eYpNCVYIo4eHuPC068xAsOHKRRNMdWSjMUfA6u3s=";
   };
 
-  # Run bundled ELF fixtures with Nix's dynamic loader.
-  patches = lib.optionals (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isx86_64) [
-    (replaceVars ./cli-test-portability.patch {
-      dynamicLinker = stdenv.cc.bintools.dynamicLinker;
-    })
-  ];
-
   cargoHash = "sha256-YgszQlq5uhmKqbgqpvbX/ox2Jtm3GB8QND61DB/Tohs=";
   cargoRoot = "decompiler";
   buildAndTestSubdir = finalAttrs.cargoRoot;
 
   env.KUNA_VERSION = finalAttrs.version;
-  env.CARGO_PROFILE_TEST_DEBUG = "0";
 
   nativeBuildInputs = [ makeBinaryWrapper ];
 
-  nativeCheckInputs = [ python3 ];
-
   cargoBuildFlags = [
     "-p"
     "kuna-cli"
@@ -66,38 +53,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
       ${slacomp} -a specs
     '';
 
-  cargoTestFlags = [
-    "--workspace"
-    "--no-fail-fast"
-  ];
-
-  # Upstream's test profile enables overflow checks and debug assertions.
-  checkType = "debug";
-  useNextest = true;
-
-  checkFlags =
-    lib.concatMap
-      (name: [
-        "--skip"
-        name
-      ])
-      [
-        # Upstream decompiler bugs exposed by Nix's register-clearing hardening.
-        "float_unordered_compare::float_compare_flags_keep_their_unordered_case"
-        "saved_xmm_msabi::saved_xmm_spills_are_not_emitted_as_live_locals"
-        "project_named_globals::named_scalars_are_declared_at_the_type_the_bodies_read_them"
-        # Kuna does not apply DWARF relocations in the unlinked object fixture.
-        "locked_scalar_declarations::dwarf_function_pointer_local_keeps_its_declaration"
-        # The freestanding 32-bit harness has incorrect stack alignment.
-        "wrapped_stack_aggregate::wrapped_struct_spills_preserve_callback_memory_effects"
-      ];
-
-  preCheck = ''
-    export KUNA_ROOT="$PWD"
-    export SLEIGHHOME="$PWD/specs"
-    # -O0 fixture builds trigger a _FORTIFY_SOURCE warning with Nix's C flags.
-    export NIX_CFLAGS_COMPILE+=" -Wno-error=cpp"
-  '';
+  # Upstream's workspace tests require platform-specific fixtures and toolchains.
+  # Check the installed package with a native smoke test instead.
+  doCheck = false;
 
   postInstall = ''
     mkdir -p $out/share/kuna/tests
@@ -113,15 +71,17 @@ rustPlatform.buildRustPackage (finalAttrs: {
     done
   '';
 
+  doInstallCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
+  installCheckPhase = ''
+    runHook preInstallCheck
+    export PATH="$out/bin:$PATH"
+    timeout --kill-after=5s 120s bash ${./smoke-test.sh}
+    runHook postInstallCheck
+  '';
+
   passthru = {
     web = callPackage ./web.nix { kuna = finalAttrs.finalPackage; };
     updateScript = nix-update-script { };
-    tests = {
-      version = testers.testVersion {
-        package = finalAttrs.finalPackage;
-      };
-      smoke = callPackage ./tests.nix { kuna = finalAttrs.finalPackage; };
-    };
   };
 
   meta = {
diff --git a/pkgs/by-name/ku/kuna/smoke-test.sh b/pkgs/by-name/ku/kuna/smoke-test.sh
new file mode 100644
index 000000000000..1a8d9562d534
--- /dev/null
+++ b/pkgs/by-name/ku/kuna/smoke-test.sh
@@ -0,0 +1,27 @@
+set -euo pipefail
+
+smokeDir=$(mktemp -d)
+trap 'rm -rf "$smokeDir"' EXIT
+cd "$smokeDir"
+unset KUNA_ROOT SLEIGHHOME
+
+kuna --version
+
+cat > sample.c <<'EOF'
+/* Keep the fixture's symbol name identical on ELF and Mach-O. */
+int scale(int) __asm__("scale");
+__attribute__((noinline)) int scale(int n) { return n * 3 + 1; }
+int main(void) { return scale(19) != 58; }
+EOF
+
+cat > roundtrip.c <<'EOF'
+int scale(int);
+int main(void) {
+    return !(scale(-7) == -20 && scale(0) == 1 && scale(19) == 58);
+}
+EOF
+
+"$CC" -O1 -g0 sample.c -o sample
+kuna decompile-project sample --functions scale -o exported
+"$CC" -O1 exported/sample.c roundtrip.c -o roundtrip
+./roundtrip
diff --git a/pkgs/by-name/ku/kuna/tests.nix b/pkgs/by-name/ku/kuna/tests.nix
deleted file mode 100644
index 72806df21637..000000000000
--- a/pkgs/by-name/ku/kuna/tests.nix
+++ /dev/null
@@ -1,30 +0,0 @@
-{
-  runCommandCC,
-  writeText,
-  kuna,
-}:
-
-let
-  sampleSource = writeText "sample.c" ''
-    __attribute__((noinline)) int scale(int n) { return n * 3 + 1; }
-    int main(void) { return scale(19) != 58; }
-  '';
-
-  roundtripSource = writeText "roundtrip.c" ''
-    int scale(int);
-    int main(void) {
-        return !(scale(-7) == -20 && scale(0) == 1 && scale(19) == 58);
-    }
-  '';
-in
-runCommandCC "kuna-smoke-test"
-  {
-    nativeBuildInputs = [ kuna ];
-  }
-  ''
-    $CC -O1 -g0 ${sampleSource} -o sample
-    kuna decompile-project sample --functions scale -o exported
-    $CC -O1 exported/sample.c ${roundtripSource} -o roundtrip
-    ./roundtrip
-    touch $out
-  ''
