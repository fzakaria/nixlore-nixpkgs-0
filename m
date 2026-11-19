From: "Tristin Stagg" <tristinstagg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mycelium-map: init at 0.5.0
Date: Thu, 19 Nov 2026 17:45:58 +0000
Message-ID: <590533.patch.2e4321042a3a@nixpkgs.nixlore.dev>
In-Reply-To: <590533@nixpkgs.nixlore.dev>
References: <590533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590533/commits/2e4321042a3af9ef3242feab0ac7c2e9641d0a34
X-GitHub-Login: twstagg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Static analysis CLI that maps the connections in a codebase. Rust core, PyO3 extension, click front end. Built with maturin and rustPlatform.

Exposed twice on purpose. python3Packages.mycelium-map for anyone who wants `import mycelium` in a withPackages env, and a top-level alias through toPythonApplication.

Builds from the Github tag. The sdist ships the crate test sources but not `tests/fixtures`, which two of those tests pull in with `include_str!("../../../tests/fixtures/...")`, so `cargo test` cannot compile from it.

Upstream requires Python 3.12 or newer, so the package is marked broken below that.

Assisted-by: pi:deepseek-v4.1-flash
Assisted-by: pi:Qwen3.8-Flash-Yamz
---
 .../python-modules/mycelium-map/default.nix   | 94 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 98 insertions(+)
 create mode 100644 pkgs/development/python-modules/mycelium-map/default.nix

diff --git a/pkgs/development/python-modules/mycelium-map/default.nix b/pkgs/development/python-modules/mycelium-map/default.nix
new file mode 100644
index 000000000000..10f0f4c18e2e
--- /dev/null
+++ b/pkgs/development/python-modules/mycelium-map/default.nix
@@ -0,0 +1,94 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  nix-update-script,
+  rustPlatform,
+  click,
+  rich,
+  pytest,
+  python,
+  pythonOlder,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "mycelium-map";
+  version = "0.5.0";
+  pyproject = true;
+
+  # Upstream requires Python 3.12 or newer.
+  disabled = pythonOlder "3.12";
+
+  # The PyPI sdist ships the crate test sources but not tests/fixtures, which two
+  # of those tests pull in with include_str!("../../../tests/fixtures/..."), so
+  # cargo test cannot even compile from it. The tag carries both.
+  src = fetchFromGitHub {
+    owner = "ScottRBK";
+    repo = "mycelium";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-p2hyXfDBm5mqF+PzfON8IrwVvMR/1jGALG43KrCLLao=";
+  };
+
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit (finalAttrs) pname src version;
+    hash = "sha256-3ytpF12AqQhLJwUnHmSIVA2h5b/5GSDB8P8U/Srw7Tc=";
+  };
+
+  # abi3 module: the interpreter only selects the installation target. The built
+  # extension has no libpython among its NEEDED entries, and it imports under
+  # Python 3.12 and 3.14.
+  env.PYO3_PYTHON = "${python.interpreter}";
+
+  nativeBuildInputs = with rustPlatform; [
+    cargoSetupHook
+    maturinBuildHook
+  ];
+
+  dependencies = [
+    click
+    rich
+  ];
+
+  nativeCheckInputs = [ pytest ];
+
+  # Python packages have no checkPhase: buildPythonPackage reassigns checkPhase
+  # to installCheckPhase, so everything goes here. Importing the CLI loads the
+  # Rust extension, so --help also proves the module was built and linked.
+  # importlib mode keeps pytest from prepending the source tree to sys.path,
+  # which would shadow the built extension module with mycelium/. The checkpoint
+  # suite drives the installed CLI through MYCELIUM_BIN and imports helpers from
+  # the tests package, so it runs from a copy of tests/ where nothing can shadow
+  # the installed mycelium. The wheel-specific tests/check_wheel.py needs uv and
+  # a built wheel, so it is not run here.
+  installCheckPhase = ''
+    runHook preInstallCheck
+
+    cargo test --workspace --offline
+    pytest --import-mode=importlib tests/test_bindings.py
+
+    mkdir -p "$NIX_BUILD_TOP/checkpoint-tests"
+    cp -r tests "$NIX_BUILD_TOP/checkpoint-tests/tests"
+    (
+      cd "$NIX_BUILD_TOP/checkpoint-tests"
+      MYCELIUM_BIN="$out/bin/mycelium-map" PYTHONPATH="$PWD" \
+        pytest --import-mode=importlib tests/test_checkpoint_exports.py
+    )
+
+    $out/bin/mycelium-map --help > /dev/null
+
+    runHook postInstallCheck
+  '';
+
+  pythonImportsCheck = [ "mycelium" ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Static analysis tool that maps the hidden network of connections in codebases";
+    homepage = "https://github.com/ScottRBK/mycelium";
+    changelog = "https://github.com/ScottRBK/mycelium/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ twstagg ];
+    mainProgram = "mycelium-map";
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d625a2f39b91..476638fd78dc 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4911,6 +4911,8 @@ with pkgs;
 
   yq = python3.pkgs.toPythonApplication python3.pkgs.yq;
 
+  mycelium-map = with python3Packages; toPythonApplication mycelium-map;
+
   mypy = with python3Packages; toPythonApplication mypy;
 
   mypy-protobuf = with python3Packages; toPythonApplication mypy-protobuf;
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 23122e29e6ac..6324bcdd1727 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11699,6 +11699,8 @@ self: super: with self; {
 
   my-pv = callPackage ../development/python-modules/my-pv { };
 
+  mycelium-map = callPackage ../development/python-modules/mycelium-map { };
+
   myfitnesspal = callPackage ../development/python-modules/myfitnesspal { };
 
   mygene = callPackage ../development/python-modules/mygene { };
