From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.tmodbus: init at 0.4.1
Date: Mon, 06 Jul 2026 01:50:35 +0000
Message-ID: <538840.patch.146e5982348b@nixpkgs.nixlore.dev>
In-Reply-To: <538840@nixpkgs.nixlore.dev>
References: <538840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538840/commits/146e5982348b6c2ad464c03273de6681bb259f65
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/tmodbus/default.nix        | 117 ++++++++++++++++++
 pkgs/top-level/python-packages.nix            |   2 +
 2 files changed, 119 insertions(+)
 create mode 100644 pkgs/development/python-modules/tmodbus/default.nix

diff --git a/pkgs/development/python-modules/tmodbus/default.nix b/pkgs/development/python-modules/tmodbus/default.nix
new file mode 100644
index 000000000000..c2add12f2075
--- /dev/null
+++ b/pkgs/development/python-modules/tmodbus/default.nix
@@ -0,0 +1,117 @@
+{
+  buildPythonPackage,
+  fetchFromGitHub,
+  hatchling,
+  hatch-vcs,
+  lib,
+  pytest-asyncio,
+  pytestCheckHook,
+  rustPlatform,
+  serialx,
+  socat,
+  tenacity,
+}:
+
+let
+  version = "0.4.1";
+
+  src = fetchFromGitHub {
+    owner = "wlcrs";
+    repo = "tmodbus";
+    tag = "v${version}";
+    hash = "sha256-pVP2QaCYkeeKhlEha7qIyNhbN1DfVyRxTSZBloEMXxc=";
+  };
+
+  rmodbus-server = rustPlatform.buildRustPackage (finalAttrs: {
+    pname = "rmodbus-server";
+    version = "0.1.0";
+
+    inherit src;
+
+    sourceRoot = "${src.name}/integration_tests/rmodbus";
+
+    cargoHash = "sha256-t7lJ7zC5+z1E/EDWTPR6cbGhcy/RmtXQXon+FiXRZlI=";
+
+    meta = {
+      description = "Rust Modbus server";
+      license = lib.licenses.bsd3;
+      mainProgram = "server";
+    };
+  });
+
+  tokio-modbus-server = rustPlatform.buildRustPackage (finalAttrs: {
+    pname = "tokio-modbus-server";
+    version = "0.1.0";
+
+    inherit src;
+
+    sourceRoot = "${src.name}/integration_tests/tokio";
+
+    cargoHash = "sha256-grYnQxf0CH7hkFq1zTMxw6brtHfCheh/O2EtPPPpVqA=";
+
+    meta = {
+      description = "Rust Tokio Modbus server";
+      license = lib.licenses.bsd3;
+      mainProgram = "tokio-server";
+    };
+  });
+in
+
+buildPythonPackage (finalAttrs: {
+  pname = "tmodbus";
+  inherit version src;
+  pyproject = true;
+
+  __structuredAttrs = true;
+
+  postPatch = ''
+    substituteInPlace \
+      integration_tests/tokio/test_tokio_client.py \
+      integration_tests/rmodbus/test_rmodbus_client.py \
+      --replace-fail "/usr/bin/socat" "${lib.getExe socat}"
+
+    mkdir -p integration_tests/{rmodbus,tokio}/target/release
+    ln -s ${lib.getExe' rmodbus-server "ascii-server"} integration_tests/rmodbus/target/release/
+    ln -s ${lib.getExe rmodbus-server} integration_tests/rmodbus/target/release/
+    ln -s ${lib.getExe tokio-modbus-server} integration_tests/tokio/target/release/
+  '';
+
+  build-system = [
+    hatch-vcs
+    hatchling
+  ];
+
+  optional-dependencies = {
+    async-serial = [
+      serialx
+    ];
+    smart = [
+      tenacity
+    ];
+  };
+
+  nativeCheckInputs = [
+    pytest-asyncio
+    pytestCheckHook
+  ]
+  ++ lib.concatAttrValues finalAttrs.passthru.optional-dependencies;
+
+  pythonImportsCheck = [
+    "tmodbus"
+  ];
+
+  passthru = {
+    inherit rmodbus-server tokio-modbus-server;
+  };
+
+  meta = {
+    description = "Modern Python Modbus library";
+    homepage = "https://github.com/wlcrs/tmodbus";
+    changelog = "https://github.com/wlcrs/tmodbus/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ hexa ];
+    badPlatforms = [
+      "aarch64-darwin" # tests fail, no indication they should work
+    ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e546436a9bc9..c95ad1659460 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -20321,6 +20321,8 @@ self: super: with self; {
 
   tmdbsimple = callPackage ../development/python-modules/tmdbsimple { };
 
+  tmodbus = callPackage ../development/python-modules/tmodbus { };
+
   tnefparse = callPackage ../development/python-modules/tnefparse { };
 
   todoist = callPackage ../development/python-modules/todoist { };
