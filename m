From: "Evan Porter" <evanwporter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] charon: init at 2026.08.15
Date: Sat, 05 Dec 2026 18:23:19 +0000
Message-ID: <598053.patch.63bb766bbcd9@nixpkgs.nixlore.dev>
In-Reply-To: <598053@nixpkgs.nixlore.dev>
References: <598053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598053/commits/63bb766bbcd972371d22acf8f92969b28638d4ef
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/charon/package.nix            | 71 +++++++++++++++++++
 pkgs/by-name/ch/charon/rust-toolchain         | 14 ++++
 .../ocaml-modules/charon/default.nix          | 35 +++------
 3 files changed, 93 insertions(+), 27 deletions(-)
 create mode 100644 pkgs/by-name/ch/charon/package.nix
 create mode 100644 pkgs/by-name/ch/charon/rust-toolchain

diff --git a/pkgs/by-name/ch/charon/package.nix b/pkgs/by-name/ch/charon/package.nix
new file mode 100644
index 000000000000..8bca22e83395
--- /dev/null
+++ b/pkgs/by-name/ch/charon/package.nix
@@ -0,0 +1,71 @@
+{
+  lib,
+  fetchFromGitHub,
+  stdenv,
+  rust-bin,
+  makeRustPlatform,
+
+  # nativeBuildInputs
+  makeWrapper,
+  cctools,
+}:
+let
+  rustToolchain = rust-bin.fromRustupToolchainFile ./rust-toolchain;
+
+  rustPlatform = makeRustPlatform {
+    cargo = rustToolchain;
+    rustc = rustToolchain;
+  };
+in
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "charon";
+  version = "2026.08.15";
+
+  src = fetchFromGitHub {
+    owner = "AeneasVerif";
+    repo = "charon";
+    tag = "nightly-${finalAttrs.version}";
+    hash = "sha256-ecRxops1EdgTulggQDA2yCFxjMp1LNnF5EEWTIsyIZw=";
+  };
+
+  # The `cargo.toml` file is not at the src root.
+  # Rather its under `charon/`
+  cargoRoot = "charon";
+  buildAndTestSubdir = "charon";
+
+  cargoHash = lib.fakeHash;
+
+  nativeBuildInputs = [
+    makeWrapper
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    cctools
+  ];
+
+  doCheck = false;
+
+  # Charon requires the rust toolchain at runtime for the semantic parsing stuff
+  postFixup = ''
+    wrapProgram $out/bin/charon \
+    --set CHARON_TOOLCHAIN_IS_IN_PATH 1 \
+    --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath [ rustToolchain ]}" \
+    --prefix PATH : "${lib.makeBinPath [ rustToolchain ]}"
+  ''
+  + lib.optionalString stdenv.hostPlatform.isDarwin ''
+    install_name_tool -add_rpath \
+    "${rustToolchain}/lib" \
+    "$out/bin/charon-driver"
+  '';
+
+  meta = {
+    description = "Analyze Rust crates without touching compiler internals";
+    homepage = "https://github.com/AeneasVerif/charon";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [
+      GaetanLepage
+      evanwporter
+    ];
+    platforms = lib.platforms.all;
+    mainProgram = "charon";
+  };
+})
diff --git a/pkgs/by-name/ch/charon/rust-toolchain b/pkgs/by-name/ch/charon/rust-toolchain
new file mode 100644
index 000000000000..47f00cd9cb08
--- /dev/null
+++ b/pkgs/by-name/ch/charon/rust-toolchain
@@ -0,0 +1,14 @@
+# https://github.com/AeneasVerif/charon/blob/nightly-2026.08.15/charon/rust-toolchain
+[toolchain]
+channel = "nightly-2026-06-01"
+components = [ "rustc-dev", "llvm-tools-preview", "rust-src", "miri" ]
+targets = [
+    "aarch64-apple-darwin",
+    "aarch64-unknown-linux-gnu",
+    "i686-unknown-linux-gnu",
+    "powerpc64-unknown-linux-gnu",
+    "riscv64gc-unknown-none-elf",
+    "x86_64-apple-darwin",
+    "x86_64-pc-windows-msvc",
+    "x86_64-unknown-linux-gnu",
+]
diff --git a/pkgs/development/ocaml-modules/charon/default.nix b/pkgs/development/ocaml-modules/charon/default.nix
index db85e9cfaab5..94a7515f47ea 100644
--- a/pkgs/development/ocaml-modules/charon/default.nix
+++ b/pkgs/development/ocaml-modules/charon/default.nix
@@ -1,8 +1,6 @@
 {
-  lib,
   buildDunePackage,
-  fetchFromGitHub,
-
+  charon,
   # propagatedBuildInputs,
   easy_logging,
   name_matcher_parser,
@@ -10,21 +8,16 @@
   unionFind,
   visitors,
   yojson,
-
-  nix-update-script,
 }:
-
 buildDunePackage (finalAttrs: {
-  pname = "charon";
-  version = "2026.08.15";
-  __structuredAttrs = true;
+  inherit (charon)
+    pname
+    version
+    src
+    meta
+    ;
 
-  src = fetchFromGitHub {
-    owner = "AeneasVerif";
-    repo = "charon";
-    tag = "nightly-${finalAttrs.version}";
-    hash = "sha256-ecRxops1EdgTulggQDA2yCFxjMp1LNnF5EEWTIsyIZw=";
-  };
+  __structuredAttrs = true;
 
   propagatedBuildInputs = [
     easy_logging
@@ -39,16 +32,4 @@ buildDunePackage (finalAttrs: {
   # running the (Rust) charon binary, which are not part of the OCaml source
   # distribution, so the tests cannot run here.
   doCheck = false;
-
-  passthru.updateScript = nix-update-script {
-    extraArgs = [ "--version=unstable" ];
-  };
-
-  meta = {
-    description = "Analyze Rust crates without touching compiler internals";
-    homepage = "https://github.com/AeneasVerif/charon";
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ GaetanLepage ];
-    platforms = lib.platforms.all;
-  };
 })
