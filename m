From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pywebtransport: init at 0.16.1
Date: Wed, 15 Apr 2026 00:47:36 +0000
Message-ID: <510133.patch.590f05ac6637@nixpkgs.nixlore.dev>
In-Reply-To: <510133@nixpkgs.nixlore.dev>
References: <510133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510133/commits/590f05ac663786b76d8ee17fd15d4db4b6db7326
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

WebTransport stack for Python

https://github.com/wtransport/pywebtransport
---
 .../python-modules/pywebtransport/default.nix | 92 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 94 insertions(+)
 create mode 100644 pkgs/development/python-modules/pywebtransport/default.nix

diff --git a/pkgs/development/python-modules/pywebtransport/default.nix b/pkgs/development/python-modules/pywebtransport/default.nix
new file mode 100644
index 000000000000..c8116561b720
--- /dev/null
+++ b/pkgs/development/python-modules/pywebtransport/default.nix
@@ -0,0 +1,92 @@
+{
+  lib,
+  buildPythonPackage,
+  clang,
+  fetchFromGitHub,
+  libclang,
+  llvmPackages,
+  msgpack,
+  pkg-config,
+  protobuf,
+  psutil,
+  pytest-asyncio,
+  pytest-cov-stub,
+  pytest-mock,
+  pytestCheckHook,
+  rustPlatform,
+  types-psutil,
+  uvloop,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "pywebtransport";
+  version = "0.16.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "wtransport";
+    repo = "pywebtransport";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-DKvWSu2ufoIsBODNfFbM9JUtY81mmUISmD+qMQ6UVDI=";
+  };
+
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit (finalAttrs) pname version src;
+    cargoRoot = "crates";
+    hash = "sha256-gplelmBqntws+64DmjOZ5xbo3L/f+3+oasi5qLXT1pg=";
+  };
+
+  build-system = with rustPlatform; [
+    cargoSetupHook
+    maturinBuildHook
+  ];
+
+  nativeBuildInputs = [
+    clang
+    llvmPackages.libclang.lib
+    pkg-config
+  ];
+
+  env.LIBCLANG_PATH = "${llvmPackages.libclang.lib}/lib";
+  env.LD_LIBRARY_PATH = "${llvmPackages.libclang.lib}/lib:${lib.getLib libclang}/lib";
+
+  prePatch = ''
+    # maturin can't find the file
+    ln -s crates/Cargo.lock Cargo.lock || true
+  '';
+
+  optional-dependencies = {
+    msgpack = [ msgpack ];
+    protobuf = [ protobuf ];
+  };
+
+  nativeCheckInputs = [
+    psutil
+    pytest-asyncio
+    pytest-cov-stub
+    pytest-mock
+    pytestCheckHook
+    types-psutil
+    uvloop
+  ]
+  ++ lib.flatten (builtins.attrValues finalAttrs.passthru.optional-dependencies);
+
+  disabledTestPaths = [
+    # Tests require network access
+    "tests/e2e"
+  ];
+
+  preCheck = ''
+    cp -v $out/lib/python*/site-packages/pywebtransport/_wtransport*.so src/pywebtransport/
+  '';
+
+  pythonImportsCheck = [ "pywebtransport" ];
+
+  meta = {
+    description = "WebTransport stack for Python";
+    homepage = "https://github.com/wtransport/pywebtransport";
+    changelog = "https://github.com/wtransport/pywebtransport/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9d4502297be8..1c54d97a45a2 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -16277,6 +16277,8 @@ self: super: with self; {
 
   pywebpush = callPackage ../development/python-modules/pywebpush { };
 
+  pywebtransport = callPackage ../development/python-modules/pywebtransport { };
+
   pywebview = callPackage ../development/python-modules/pywebview { };
 
   pywemo = callPackage ../development/python-modules/pywemo { };
