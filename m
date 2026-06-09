From: "Ch4s3r" <patrick.lampe.dittmer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] headroom-ai: init at 0.24.0, ast-grep-cli: init at 0.43.0
Date: Tue, 09 Jun 2026 14:27:15 +0000
Message-ID: <529964.patch.9d500808e602@nixpkgs.nixlore.dev>
In-Reply-To: <529964@nixpkgs.nixlore.dev>
References: <529964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529964/commits/9d500808e602c8b6cd6501704ee53e75c2f009eb
X-GitHub-Login: Ch4s3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Context compression layer for LLM applications (60-95% fewer tokens).
Uses maturin (PyO3 + Rust), patches ort-download-binaries to ort-load-dynamic
for nix sandbox compatibility. Packages ast-grep-cli as Python binary wrapper.

Co-Authored-By: Claude Sonnet 4.6 <noreply@anthropic.com>
---
 .../python-modules/ast-grep-cli/default.nix   | 41 ++++++++
 .../python-modules/headroom/default.nix       | 96 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 pkgs/top-level/python-packages.nix            |  4 +
 4 files changed, 143 insertions(+)
 create mode 100644 pkgs/development/python-modules/ast-grep-cli/default.nix
 create mode 100644 pkgs/development/python-modules/headroom/default.nix

diff --git a/pkgs/development/python-modules/ast-grep-cli/default.nix b/pkgs/development/python-modules/ast-grep-cli/default.nix
new file mode 100644
index 000000000000..9cd119fb2691
--- /dev/null
+++ b/pkgs/development/python-modules/ast-grep-cli/default.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  rustPlatform,
+  nix-update-script,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "ast-grep-cli";
+  version = "0.43.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "ast-grep";
+    repo = "ast-grep";
+    tag = finalAttrs.version;
+    hash = "sha256-qQkG04aGaw3U/FFP1omlsoAKfNsVKafgJlVzAxvHkcA=";
+  };
+
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit (finalAttrs) pname version src;
+    hash = "sha256-YL76pCvCco9u8nAGIuiEciQrgUgaPx1s8hHyu2x3KmI=";
+  };
+
+  nativeBuildInputs = with rustPlatform; [
+    cargoSetupHook
+    maturinBuildHook
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Structural search and rewrite code using AST patterns";
+    homepage = "https://ast-grep.github.io/";
+    changelog = "https://github.com/ast-grep/ast-grep/blob/${finalAttrs.version}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ ch4s3r ];
+    mainProgram = "sg";
+  };
+})
diff --git a/pkgs/development/python-modules/headroom/default.nix b/pkgs/development/python-modules/headroom/default.nix
new file mode 100644
index 000000000000..339d036c9e2c
--- /dev/null
+++ b/pkgs/development/python-modules/headroom/default.nix
@@ -0,0 +1,96 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  rustPlatform,
+  stdenv,
+  libiconv,
+  onnxruntime,
+
+  # build-system
+  cffi,
+
+  # dependencies
+  click,
+  fastapi,
+  httpx,
+  litellm,
+  opentelemetry-api,
+  pydantic,
+  rich,
+  tiktoken,
+  uvicorn,
+  ast-grep-cli,
+  tomli,
+
+  nix-update-script,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "headroom-ai";
+  version = "0.24.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "chopratejas";
+    repo = "headroom";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-765aekIjf9oMdY7prRT2CqeDGtXEEDQn43GQkaTeAaY=";
+  };
+
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit (finalAttrs) pname version src;
+    hash = "sha256-WQBvil0bsS6/Z6b+uRauwOQq4VZ57VwAoghcyFdVgLE=";
+  };
+
+  postPatch = ''
+    substituteInPlace crates/headroom-core/Cargo.toml \
+      --replace-fail '"ort-download-binaries-rustls-tls"' '"ort-load-dynamic"'
+  '';
+
+  nativeBuildInputs = [
+    cffi
+  ]
+  ++ (with rustPlatform; [
+    cargoSetupHook
+    maturinBuildHook
+  ]);
+
+  buildInputs = [ onnxruntime ] ++ lib.optionals stdenv.hostPlatform.isDarwin [ libiconv ];
+
+  env = {
+    ORT_DYLIB_PATH = "${onnxruntime}/lib/libonnxruntime${stdenv.hostPlatform.extensions.sharedLibrary}";
+  };
+
+  propagatedBuildInputs = [
+    ast-grep-cli
+    click
+    fastapi
+    httpx
+    litellm
+    opentelemetry-api
+    pydantic
+    rich
+    tiktoken
+    uvicorn
+  ]
+  ++ lib.optionals (lib.versionOlder "3.11" finalAttrs.pythonVersion or "3.11") [ tomli ];
+
+  pythonRelaxDeps = [ "litellm" ];
+
+  doCheck = false;
+
+  pythonImportsCheck = [ "headroom" ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Context compression layer for LLM applications — 60–95% fewer tokens";
+    homepage = "https://github.com/chopratejas/headroom";
+    changelog = "https://github.com/chopratejas/headroom/blob/v${finalAttrs.version}/CHANGELOG.md";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ ch4s3r ];
+    mainProgram = "headroom";
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 30674f248999..29fa17c05c62 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2396,6 +2396,8 @@ with pkgs;
 
   hpccm = with python3Packages; toPythonApplication hpccm;
 
+  headroom = with python3Packages; toPythonApplication headroom-ai;
+
   html-proofer = callPackage ../tools/misc/html-proofer { };
 
   httpie = with python3Packages; toPythonApplication httpie;
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 984026690e5e..4429486441e0 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1092,6 +1092,8 @@ self: super: with self; {
 
   asserts = callPackage ../development/python-modules/asserts { };
 
+  ast-grep-cli = callPackage ../development/python-modules/ast-grep-cli { };
+
   ast-grep-py = callPackage ../development/python-modules/ast-grep-py { };
 
   asterisk-mbox = callPackage ../development/python-modules/asterisk-mbox { };
@@ -7094,6 +7096,8 @@ self: super: with self; {
 
   headerparser = callPackage ../development/python-modules/headerparser { };
 
+  headroom-ai = callPackage ../development/python-modules/headroom { };
+
   heapdict = callPackage ../development/python-modules/heapdict { };
 
   heatmiserv3 = callPackage ../development/python-modules/heatmiserv3 { };
