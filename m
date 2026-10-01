From: "Connor Nelson" <Connor@ConnorNelson.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kuna: init at 1.980
Date: Thu, 01 Oct 2026 21:30:31 +0000
Message-ID: <569190.patch.435922ab1d26@nixpkgs.nixlore.dev>
In-Reply-To: <569190@nixpkgs.nixlore.dev>
References: <569190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569190/commits/435922ab1d2636939277e5353b276391971b4d9a
X-GitHub-Login: ConnorNelson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-6)
---
 .../ku/kuna/cli-test-portability.patch        |  47 ++++++
 pkgs/by-name/ku/kuna/package.nix              | 136 ++++++++++++++++++
 pkgs/by-name/ku/kuna/tests.nix                |  30 ++++
 pkgs/by-name/ku/kuna/web.nix                  | 108 ++++++++++++++
 4 files changed, 321 insertions(+)
 create mode 100644 pkgs/by-name/ku/kuna/cli-test-portability.patch
 create mode 100644 pkgs/by-name/ku/kuna/package.nix
 create mode 100644 pkgs/by-name/ku/kuna/tests.nix
 create mode 100644 pkgs/by-name/ku/kuna/web.nix

diff --git a/pkgs/by-name/ku/kuna/cli-test-portability.patch b/pkgs/by-name/ku/kuna/cli-test-portability.patch
new file mode 100644
index 000000000000..2aef1dfcd5ae
--- /dev/null
+++ b/pkgs/by-name/ku/kuna/cli-test-portability.patch
@@ -0,0 +1,47 @@
+diff --git a/decompiler/crates/kuna-cli/tests/common/process.rs b/decompiler/crates/kuna-cli/tests/common/process.rs
+--- a/decompiler/crates/kuna-cli/tests/common/process.rs
++++ b/decompiler/crates/kuna-cli/tests/common/process.rs
+@@ -1,5 +1,7 @@
+ //! Process handling shared by CLI integration tests.
+
++use object::read::elf::{ElfFile64, ProgramHeader};
++use std::ffi::OsStr;
+ use std::io::{ErrorKind, Read};
+ use std::process::{Command, Output, Stdio};
+ use std::thread;
+@@ -12,6 +14,11 @@
+
+ /// Treat a spawn NotFound as optional; require successful execution otherwise.
+ pub fn optional_output(command: &mut Command) -> Option<Output> {
++    if needs_nix_loader(command.get_program()) {
++        let mut wrapped = Command::new("@dynamicLinker@");
++        wrapped.arg(command.get_program()).args(command.get_args());
++        *command = wrapped;
++    }
+     match command.output() {
+         Ok(output) => {
+             assert!(
+@@ -25,6 +32,23 @@
+         Err(error) if error.kind() == ErrorKind::NotFound => None,
+         Err(error) => panic!("cannot run {command:?}: {error}"),
+     }
++}
++
++/// Select fixtures that request the conventional x86-64 glibc loader.
++fn needs_nix_loader(path: &OsStr) -> bool {
++    let Ok(data) = std::fs::read(path) else {
++        return false;
++    };
++    let Ok(elf) = ElfFile64::<object::Endianness>::parse(data.as_slice()) else {
++        return false;
++    };
++    elf.elf_program_headers().iter().any(|header| {
++        header
++            .interpreter(elf.endian(), data.as_slice())
++            .ok()
++            .flatten()
++            == Some(&b"/lib64/ld-linux-x86-64.so.2"[..])
++    })
+ }
+
+ /// Drain both pipes while polling; kill and reap the child when its cap expires.
diff --git a/pkgs/by-name/ku/kuna/package.nix b/pkgs/by-name/ku/kuna/package.nix
new file mode 100644
index 000000000000..702b6e7b1d49
--- /dev/null
+++ b/pkgs/by-name/ku/kuna/package.nix
@@ -0,0 +1,136 @@
+{
+  lib,
+  stdenv,
+  buildPackages,
+  rustPlatform,
+  fetchFromGitHub,
+  makeBinaryWrapper,
+  replaceVars,
+  python3,
+  testers,
+  callPackage,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "kuna";
+  version = "1.980";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "Noelo-Lab";
+    repo = "kuna";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Tp0eYpNCVYIo4eHuPC068xAsOHKRRNMdWSjMUfA6u3s=";
+  };
+
+  # Run bundled ELF fixtures with Nix's dynamic loader.
+  patches = lib.optionals (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isx86_64) [
+    (replaceVars ./cli-test-portability.patch {
+      dynamicLinker = stdenv.cc.bintools.dynamicLinker;
+    })
+  ];
+
+  cargoHash = "sha256-YgszQlq5uhmKqbgqpvbX/ox2Jtm3GB8QND61DB/Tohs=";
+  cargoRoot = "decompiler";
+  buildAndTestSubdir = finalAttrs.cargoRoot;
+
+  env.KUNA_VERSION = finalAttrs.version;
+  env.CARGO_PROFILE_TEST_DEBUG = "0";
+
+  nativeBuildInputs = [ makeBinaryWrapper ];
+
+  nativeCheckInputs = [ python3 ];
+
+  cargoBuildFlags = [
+    "-p"
+    "kuna-cli"
+    "-p"
+    "kuna-console"
+    "-p"
+    "kuna-slacomp"
+    "-p"
+    "kuna-harness"
+  ];
+
+  postBuild =
+    let
+      slacomp =
+        if stdenv.buildPlatform.canExecute stdenv.hostPlatform then
+          "target/${stdenv.hostPlatform.rust.rustcTarget}/release/slacomp"
+        else
+          "${buildPackages.kuna}/bin/slacomp";
+    in
+    ''
+      ${slacomp} -a specs
+    '';
+
+  cargoTestFlags = [
+    "--workspace"
+    "--no-fail-fast"
+  ];
+
+  # Upstream's test profile enables overflow checks and debug assertions.
+  checkType = "debug";
+  useNextest = true;
+
+  checkFlags =
+    lib.concatMap
+      (name: [
+        "--skip"
+        name
+      ])
+      [
+        # Upstream decompiler bugs exposed by Nix's register-clearing hardening.
+        "float_unordered_compare::float_compare_flags_keep_their_unordered_case"
+        "saved_xmm_msabi::saved_xmm_spills_are_not_emitted_as_live_locals"
+        "project_named_globals::named_scalars_are_declared_at_the_type_the_bodies_read_them"
+        # Kuna does not apply DWARF relocations in the unlinked object fixture.
+        "locked_scalar_declarations::dwarf_function_pointer_local_keeps_its_declaration"
+        # The freestanding 32-bit harness has incorrect stack alignment.
+        "wrapped_stack_aggregate::wrapped_struct_spills_preserve_callback_memory_effects"
+      ];
+
+  preCheck = ''
+    export KUNA_ROOT="$PWD"
+    export SLEIGHHOME="$PWD/specs"
+    # -O0 fixture builds trigger a _FORTIFY_SOURCE warning with Nix's C flags.
+    export NIX_CFLAGS_COMPILE+=" -Wno-error=cpp"
+  '';
+
+  postInstall = ''
+    mkdir -p $out/share/kuna/tests
+    cp -r specs $out/share/kuna/
+    cp -r tests/datatests $out/share/kuna/tests/
+    install -Dm644 -t $out/share/licenses/kuna LICENSE NOTICE
+
+    wrapProgram $out/bin/kuna \
+      --set-default KUNA_ROOT $out/share/kuna
+    for program in decomp_dbg decomp_test_dbg; do
+      wrapProgram $out/bin/$program \
+        --set-default SLEIGHHOME $out/share/kuna/specs
+    done
+  '';
+
+  passthru = {
+    web = callPackage ./web.nix { kuna = finalAttrs.finalPackage; };
+    updateScript = nix-update-script { };
+    tests = {
+      version = testers.testVersion {
+        package = finalAttrs.finalPackage;
+      };
+      smoke = callPackage ./tests.nix { kuna = finalAttrs.finalPackage; };
+    };
+  };
+
+  meta = {
+    description = "Agent-first binary decompiler based on Ghidra";
+    homepage = "https://kuna.noelo.org";
+    changelog = "https://github.com/Noelo-Lab/kuna/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ connornelson ];
+    mainProgram = "kuna";
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+  };
+})
diff --git a/pkgs/by-name/ku/kuna/tests.nix b/pkgs/by-name/ku/kuna/tests.nix
new file mode 100644
index 000000000000..72806df21637
--- /dev/null
+++ b/pkgs/by-name/ku/kuna/tests.nix
@@ -0,0 +1,30 @@
+{
+  runCommandCC,
+  writeText,
+  kuna,
+}:
+
+let
+  sampleSource = writeText "sample.c" ''
+    __attribute__((noinline)) int scale(int n) { return n * 3 + 1; }
+    int main(void) { return scale(19) != 58; }
+  '';
+
+  roundtripSource = writeText "roundtrip.c" ''
+    int scale(int);
+    int main(void) {
+        return !(scale(-7) == -20 && scale(0) == 1 && scale(19) == 58);
+    }
+  '';
+in
+runCommandCC "kuna-smoke-test"
+  {
+    nativeBuildInputs = [ kuna ];
+  }
+  ''
+    $CC -O1 -g0 ${sampleSource} -o sample
+    kuna decompile-project sample --functions scale -o exported
+    $CC -O1 exported/sample.c ${roundtripSource} -o roundtrip
+    ./roundtrip
+    touch $out
+  ''
diff --git a/pkgs/by-name/ku/kuna/web.nix b/pkgs/by-name/ku/kuna/web.nix
new file mode 100644
index 000000000000..2db35ab83263
--- /dev/null
+++ b/pkgs/by-name/ku/kuna/web.nix
@@ -0,0 +1,108 @@
+{
+  stdenvNoCC,
+  pkgsCross,
+  buildPackages,
+  binaryen,
+  lld,
+  python3,
+  nodejs,
+  kuna,
+}:
+
+let
+  wasm = pkgsCross.wasm32-wasip1.rustPlatform.buildRustPackage {
+    pname = "kuna-wasm";
+    inherit (kuna)
+      version
+      src
+      cargoDeps
+      cargoRoot
+      buildAndTestSubdir
+      ;
+
+    env = {
+      KUNA_VERSION = kuna.version;
+      RUSTFLAGS = "-C linker=${lld}/bin/wasm-ld";
+    };
+    cargoBuildFlags = [
+      "-p"
+      "kuna-wasm"
+      "--bin"
+      "kuna_wasm"
+    ];
+
+    # Exercise the WASI module through the web integration tests below.
+    doCheck = false;
+
+    installPhase = ''
+      runHook preInstall
+      mkdir -p $out
+      cp target/wasm32-wasip1/release/kuna_wasm.wasm $out/
+      runHook postInstall
+    '';
+  };
+in
+stdenvNoCC.mkDerivation {
+  pname = "kuna-web";
+  inherit (kuna) version src;
+
+  __structuredAttrs = true;
+  strictDeps = true;
+  dontConfigure = true;
+
+  nativeBuildInputs = [
+    binaryen
+    python3
+  ];
+  nativeCheckInputs = [ nodejs ];
+
+  buildPhase = ''
+    runHook preBuild
+    cd integrations/web
+    mkdir dist
+    cp -r index.html compare-samples.js kuna-web.js kuna-worker.js \
+      kuna-worker-client.js zip.js sha256.js assets decompile vendor dist/
+    wasm-opt -Oz ${wasm}/kuna_wasm.wasm -o dist/kuna_wasm.wasm
+
+    python3 - <<'PY'
+    import base64, json, pathlib, shutil
+    root = pathlib.Path("${buildPackages.kuna}/share/kuna/specs")
+    small = {}
+    for source in sorted(root.rglob("*")):
+        if source.is_file() and source.suffix in {".ldefs", ".pspec", ".cspec", ".dwarf", ".sla"}:
+            relative = source.relative_to(root)
+            target = pathlib.Path("dist/specs") / relative
+            target.parent.mkdir(parents=True, exist_ok=True)
+            shutil.copyfile(source, target)
+            if source.suffix != ".sla":
+                small[relative.as_posix()] = base64.b64encode(source.read_bytes()).decode("ascii")
+    pathlib.Path("dist/specs-small.json").write_text(json.dumps(small, separators=(",", ":")))
+    PY
+    runHook postBuild
+  '';
+
+  doCheck = true;
+  checkPhase = ''
+    runHook preCheck
+    node test/glue.mjs
+    node test/worker.mjs
+    runHook postCheck
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out
+    cp -r dist/. $out/
+    runHook postInstall
+  '';
+
+  meta = {
+    inherit (kuna.meta)
+      homepage
+      license
+      maintainers
+      platforms
+      ;
+    description = "Browser interface for the Kuna binary decompiler";
+  };
+}
