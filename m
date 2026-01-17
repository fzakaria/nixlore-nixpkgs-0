From: "Pieter Pel" <pelpieter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] kreuzberg: init at 4.0.0rc21
Date: Sat, 17 Jan 2026 14:23:43 +0000
Message-ID: <481041.patch.20f67bf002aa@nixpkgs.nixlore.dev>
In-Reply-To: <481041@nixpkgs.nixlore.dev>
References: <481041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481041/commits/20f67bf002aac3ba07b6d2b3a1e3e504d8c7b66a
X-GitHub-Login: PieterPel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/kreuzberg/default.nix      | 124 ++++++++++++++++++
 pkgs/top-level/python-packages.nix            |   2 +
 2 files changed, 126 insertions(+)
 create mode 100644 pkgs/development/python-modules/kreuzberg/default.nix

diff --git a/pkgs/development/python-modules/kreuzberg/default.nix b/pkgs/development/python-modules/kreuzberg/default.nix
new file mode 100644
index 000000000000..d3543d57a268
--- /dev/null
+++ b/pkgs/development/python-modules/kreuzberg/default.nix
@@ -0,0 +1,124 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  cargo,
+  rustc,
+  cmake,
+  buildPythonPackage,
+  nix-update-script,
+  pdfium-binaries,
+  python,
+}:
+
+let
+  version = "4.0.0rc21";
+
+  src = fetchFromGitHub {
+    owner = "kreuzberg-dev";
+    repo = "kreuzberg";
+    rev = "v4.0.0-rc.21";
+    hash = "sha256-H2NiAK0/UY4CK3hpiRSe+J9EpXFqupyVHeDQrYHAK9s=";
+  };
+
+in
+buildPythonPackage rec {
+  pname = "kreuzberg";
+  inherit version src;
+  pyproject = true;
+  sourceRoot = "${src.name}/packages/python";
+
+  # Point vendoring at the workspace root so Cargo.lock is found.
+  cargoRoot = ".";
+
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit src cargoRoot;
+    hash = "sha256-XFOoNyCJgb6u2X8le2043gmsMS0Rsf+g+QdCnLaRpXM=";
+  };
+
+  postPatch = ''
+    cp ../../Cargo.lock Cargo.lock
+
+    if [ -e ../../.cargo/config.toml ]; then
+      substituteInPlace ../../.cargo/config.toml \
+        --replace "build-std = [\"panic_abort\", \"std\"]" "" \
+        --replace "[unstable]" ""
+    fi
+
+    substituteInPlace ../../crates/kreuzberg-ffi/build.rs \
+      --replace 'std::fs::write("kreuzberg-ffi.pc"' 'std::fs::write(&format!("{}/kreuzberg-ffi.pc", std::env::var("OUT_DIR").unwrap())' \
+      --replace 'std::fs::write("kreuzberg-ffi-install.pc"' 'std::fs::write(&format!("{}/kreuzberg-ffi-install.pc", std::env::var("OUT_DIR").unwrap())'
+  '';
+
+  dontUseCmakeConfigure = true;
+
+  nativeBuildInputs = [
+    cargo
+    rustc
+    cmake
+    rustPlatform.cargoSetupHook
+    rustPlatform.maturinBuildHook
+  ];
+
+  buildInputs = [
+    pdfium-binaries
+  ];
+
+  env = {
+    KREUZBERG_PDFIUM_PREBUILT = pdfium-binaries;
+    CARGO_TARGET_DIR = "target";
+  };
+
+  # Build the Rust CLI and embed it in the wheel so the console script works.
+  preBuild = ''
+    cargo build -p kreuzberg-cli --release --features all --locked --offline
+
+    if [ -n "''${CARGO_TARGET_DIR-}" ]; then
+      target_dir=''${CARGO_TARGET_DIR}
+    else
+      target_dir=target
+    fi
+
+    cli_path=$(find "''${target_dir}" -type f \( -name kreuzberg -o -name kreuzberg-cli \) | head -n1)
+    if [ -z "''${cli_path}" ]; then
+      echo "kreuzberg CLI binary was not produced during build" >&2
+      exit 1
+    fi
+
+    cli_name=$(basename "''${cli_path}")
+    install -Dm755 "''${cli_path}" "kreuzberg/''${cli_name}"
+    if [ "''${cli_name}" != "kreuzberg-cli" ]; then
+      ln -sf "''${cli_name}" kreuzberg/kreuzberg-cli
+    fi
+  '';
+
+  postInstall = ''
+    for name in kreuzberg-cli kreuzberg; do
+      if [ -e "$out/${python.sitePackages}/kreuzberg/$name" ]; then
+        install -Dm755 "$out/${python.sitePackages}/kreuzberg/$name" "$out/bin/$name"
+      fi
+    done
+  '';
+
+  pythonCheckInterpreter = python;
+  pythonImportsCheck = [ "kreuzberg" ];
+
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--version-regex"
+      "4\.0\.0rc.*"
+    ];
+  };
+
+  meta = {
+    description = "High-performance document intelligence library for Python with Rust core";
+    homepage = "https://github.com/kreuzberg-dev/kreuzberg";
+    changelog = "https://kreuzberg.dev/CHANGELOG/";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ pelpieter ];
+    platforms = [
+      "x86_64-linux"
+      "aarch64-darwin"
+    ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 1a285e53dbaa..e59a0972db5c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8167,6 +8167,8 @@ self: super: with self; {
 
   krb5 = callPackage ../development/python-modules/krb5 { krb5-c = pkgs.krb5; };
 
+  kreuzberg = callPackage ../development/python-modules/kreuzberg { };
+
   krfzf-py = callPackage ../development/python-modules/krfzf-py { };
 
   kserve = callPackage ../development/python-modules/kserve { };
