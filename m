From: "Frederic Ruget" <fred@atlant.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] reproto: init at 0.3.6
Date: Sun, 11 Oct 2026 19:05:48 +0000
Message-ID: <572923.patch.b6c149d79ab6@nixpkgs.nixlore.dev>
In-Reply-To: <572923@nixpkgs.nixlore.dev>
References: <572923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572923/commits/b6c149d79ab63d8c29ed7bd7cc60cdd38735de42
X-GitHub-Login: douzebis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With the four libraries it needs, as python3Packages entries that take
their source, version and vendored crates from reproto:
python3Packages.fdp-scan, python3Packages.prototext-codec,
python3Packages.prototext-graph, python3Packages.tree-sitter-textproto.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/re/reproto/package.nix           | 118 ++++++++++++++++++
 .../python-modules/fdp-scan/default.nix       |  42 +++++++
 .../prototext-codec/default.nix               |  42 +++++++
 .../prototext-graph/default.nix               |  36 ++++++
 .../tree-sitter-textproto/default.nix         |  42 +++++++
 pkgs/top-level/python-packages.nix            |   8 ++
 6 files changed, 288 insertions(+)
 create mode 100644 pkgs/by-name/re/reproto/package.nix
 create mode 100644 pkgs/development/python-modules/fdp-scan/default.nix
 create mode 100644 pkgs/development/python-modules/prototext-codec/default.nix
 create mode 100644 pkgs/development/python-modules/prototext-graph/default.nix
 create mode 100644 pkgs/development/python-modules/tree-sitter-textproto/default.nix

diff --git a/pkgs/by-name/re/reproto/package.nix b/pkgs/by-name/re/reproto/package.nix
new file mode 100644
index 000000000000..daaa7daebadb
--- /dev/null
+++ b/pkgs/by-name/re/reproto/package.nix
@@ -0,0 +1,118 @@
+{
+  lib,
+  stdenv,
+  python3Packages,
+  fetchFromGitHub,
+  rustPlatform,
+  installShellFiles,
+  protobuf,
+  buf,
+  prototext,
+  versionCheckHook,
+
+  # passthru
+  nix-update-script,
+}:
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "reproto";
+  version = "0.3.6";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "douzebis";
+    repo = "prototools";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-PTOmgGRMhMrss2HBwgLp7ub7uNVncNVkT63W+7wqk3U=";
+  };
+
+  sourceRoot = "${finalAttrs.src.name}/reproto";
+
+  build-system = [ python3Packages.setuptools ];
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  dependencies = with python3Packages; [
+    click
+    google-re2
+    # The Python library. A bare `protobuf` would be the function argument
+    # above, the top-level package that provides protoc for the tests:
+    # `with` never shadows a function argument.
+    python3Packages.protobuf
+    pyvis
+    pyyaml
+    rapidfuzz
+    rich
+    tree-sitter
+    # Built from this package's source, at its version, with the
+    # vendored crates below: they move with it (python-modules).
+    fdp-scan
+    prototext-codec
+    prototext-graph
+    tree-sitter-textproto
+  ];
+
+  # The tests compile their fixtures with protoc, normalize the .proto
+  # files they render with buf, and compare with prototext's decoding.
+  nativeCheckInputs = [
+    buf
+    protobuf # protoc, the top-level package; not the Python library
+    prototext
+  ]
+  ++ (with python3Packages; [
+    pytest-xdist
+    pytestCheckHook
+    tree-sitter-language-pack
+  ]);
+
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion --cmd reproto \
+      --bash <(_REPROTO_COMPLETE=bash_source $out/bin/reproto) \
+      --zsh <(_REPROTO_COMPLETE=zsh_source $out/bin/reproto) \
+      --fish <(_REPROTO_COMPLETE=fish_source $out/bin/reproto)
+    REPROTO_GEN_MAN=$out/share/man/man1 $out/bin/reproto
+  '';
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  # versionCheckHook checks mainProgram; the package's other program too.
+  postInstallCheck = ''
+    $out/bin/reproto-instantiate-schema --version | grep -F ${finalAttrs.version}
+  '';
+
+  pythonImportsCheck = [ "reproto" ];
+
+  passthru = {
+    # The Rust libraries' vendored Cargo dependencies: the source's
+    # Cargo.lock. fdp-scan, prototext-codec and prototext-graph take them
+    # from here.
+    cargoDeps = rustPlatform.fetchCargoVendor {
+      inherit (finalAttrs) pname version src;
+      hash = "sha256-aHobnBJJWsMem2oehd8pNwlrXHdjnY/it20mGK9+N2s=";
+    };
+    # Only v-prefixed release tags
+    updateScript = nix-update-script {
+      extraArgs = [
+        "--version-regex"
+        "^v(\\d+\\.\\d+\\.\\d+)$"
+      ];
+    };
+  };
+
+  meta = {
+    description = "Reconstruct .proto sources and schema databases from protobuf descriptors";
+    longDescription = ''
+      reproto turns compiled protobuf descriptor sets (.pb, or the
+      descriptors protoscan finds in a binary) back into .proto source
+      files, and builds the schema databases prototext and protolens use to
+      decode messages without their original sources.
+    '';
+    homepage = "https://github.com/douzebis/prototools";
+    changelog = "https://github.com/douzebis/prototools/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ douzebis ];
+    mainProgram = "reproto";
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/development/python-modules/fdp-scan/default.nix b/pkgs/development/python-modules/fdp-scan/default.nix
new file mode 100644
index 000000000000..2ce17a0328b5
--- /dev/null
+++ b/pkgs/development/python-modules/fdp-scan/default.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  buildPythonPackage,
+  rustPlatform,
+  protobuf,
+  pytestCheckHook,
+  reproto,
+}:
+
+buildPythonPackage {
+  pname = "fdp-scan";
+  inherit (reproto) src version cargoDeps;
+  pyproject = true;
+  __structuredAttrs = true;
+
+  # nixpkgs-update: no auto update
+  # Built from reproto's source, at its version, with its vendored crates:
+  # reproto needs all four of these libraries at exactly its version, so
+  # they move with it, in reproto's update.
+
+  buildAndTestSubdir = "fdp-scan-pyo3";
+
+  nativeBuildInputs = [ rustPlatform.cargoSetupHook ];
+
+  build-system = [ rustPlatform.maturinBuildHook ];
+
+  nativeCheckInputs = [
+    protobuf
+    pytestCheckHook
+  ];
+
+  enabledTestPaths = [ "fdp-scan-pyo3/tests" ];
+
+  pythonImportsCheck = [ "fdp_scan_lib" ];
+
+  meta = {
+    description = "Python bindings to the scan for protobuf descriptors embedded in binaries";
+    homepage = "https://github.com/douzebis/prototools";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ douzebis ];
+  };
+}
diff --git a/pkgs/development/python-modules/prototext-codec/default.nix b/pkgs/development/python-modules/prototext-codec/default.nix
new file mode 100644
index 000000000000..1dddb6103000
--- /dev/null
+++ b/pkgs/development/python-modules/prototext-codec/default.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  buildPythonPackage,
+  rustPlatform,
+  protobuf,
+  pytestCheckHook,
+  reproto,
+}:
+
+buildPythonPackage {
+  pname = "prototext-codec";
+  inherit (reproto) src version cargoDeps;
+  pyproject = true;
+  __structuredAttrs = true;
+
+  # nixpkgs-update: no auto update
+  # Built from reproto's source, at its version, with its vendored crates:
+  # reproto needs all four of these libraries at exactly its version, so
+  # they move with it, in reproto's update.
+
+  buildAndTestSubdir = "prototext-pyo3";
+
+  nativeBuildInputs = [ rustPlatform.cargoSetupHook ];
+
+  build-system = [ rustPlatform.maturinBuildHook ];
+
+  nativeCheckInputs = [
+    protobuf
+    pytestCheckHook
+  ];
+
+  enabledTestPaths = [ "prototext-pyo3/tests" ];
+
+  pythonImportsCheck = [ "prototext_codec_lib" ];
+
+  meta = {
+    description = "Python bindings to prototext's lossless protobuf codec";
+    homepage = "https://github.com/douzebis/prototools";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ douzebis ];
+  };
+}
diff --git a/pkgs/development/python-modules/prototext-graph/default.nix b/pkgs/development/python-modules/prototext-graph/default.nix
new file mode 100644
index 000000000000..dd241e76319a
--- /dev/null
+++ b/pkgs/development/python-modules/prototext-graph/default.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  buildPythonPackage,
+  rustPlatform,
+  reproto,
+}:
+
+buildPythonPackage {
+  pname = "prototext-graph";
+  inherit (reproto) src version cargoDeps;
+  pyproject = true;
+  __structuredAttrs = true;
+
+  # nixpkgs-update: no auto update
+  # Built from reproto's source, at its version, with its vendored crates:
+  # reproto needs all four of these libraries at exactly its version, so
+  # they move with it, in reproto's update.
+
+  buildAndTestSubdir = "prototext-graph-pyo3";
+
+  nativeBuildInputs = [ rustPlatform.cargoSetupHook ];
+
+  build-system = [ rustPlatform.maturinBuildHook ];
+
+  # There are no Python tests
+  doCheck = false;
+
+  pythonImportsCheck = [ "prototext_graph_lib" ];
+
+  meta = {
+    description = "Python bindings to the prototools scoring graph builder";
+    homepage = "https://github.com/douzebis/prototools";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ douzebis ];
+  };
+}
diff --git a/pkgs/development/python-modules/tree-sitter-textproto/default.nix b/pkgs/development/python-modules/tree-sitter-textproto/default.nix
new file mode 100644
index 000000000000..a1292d14fb69
--- /dev/null
+++ b/pkgs/development/python-modules/tree-sitter-textproto/default.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  buildPythonPackage,
+  setuptools,
+  reproto,
+}:
+
+buildPythonPackage {
+  pname = "tree-sitter-textproto";
+  inherit (reproto) src version;
+  pyproject = true;
+  __structuredAttrs = true;
+
+  # nixpkgs-update: no auto update
+  # Built from reproto's source, at its version, with its vendored crates:
+  # reproto needs all four of these libraries at exactly its version, so
+  # they move with it, in reproto's update.
+
+  sourceRoot = "${reproto.src.name}/reproto/tree-sitter-textproto";
+
+  build-system = [ setuptools ];
+
+  # There are no tests
+  doCheck = false;
+
+  pythonImportsCheck = [ "tree_sitter_textproto" ];
+
+  meta = {
+    description = "Textproto grammar for tree-sitter";
+    longDescription = ''
+      The protobuf text format grammar prototools uses, modified from
+      PorterAtGoogle's tree-sitter-textproto to also parse a bare field
+      number as a field name.
+    '';
+    homepage = "https://github.com/douzebis/prototools";
+    license = with lib.licenses; [
+      isc
+      mit
+    ];
+    maintainers = with lib.maintainers; [ douzebis ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9acd77c6593a..5b41cbfc4f71 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6067,6 +6067,8 @@ self: super: with self; {
 
   favicon = callPackage ../development/python-modules/favicon { };
 
+  fdp-scan = callPackage ../development/python-modules/fdp-scan { };
+
   fe25519 = callPackage ../development/python-modules/fe25519 { };
 
   feather-format = callPackage ../development/python-modules/feather-format { };
@@ -14217,6 +14219,10 @@ self: super: with self; {
 
   protonup-ng = callPackage ../development/python-modules/protonup-ng { };
 
+  prototext-codec = callPackage ../development/python-modules/prototext-codec { };
+
+  prototext-graph = callPackage ../development/python-modules/prototext-graph { };
+
   prov = callPackage ../development/python-modules/prov { };
 
   prowlpy = callPackage ../development/python-modules/prowlpy { };
@@ -21274,6 +21280,8 @@ self: super: with self; {
 
   tree-sitter-sql = callPackage ../development/python-modules/tree-sitter-sql { };
 
+  tree-sitter-textproto = callPackage ../development/python-modules/tree-sitter-textproto { };
+
   tree-sitter-typescript = callPackage ../development/python-modules/tree-sitter-typescript { };
 
   tree-sitter-yaml = callPackage ../development/python-modules/tree-sitter-yaml { };
