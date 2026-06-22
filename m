From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.blastdns: init at 1.9.1-unstable-2026-04-15
Date: Mon, 22 Jun 2026 21:32:10 +0000
Message-ID: <534386.patch.36cca9061f0e@nixpkgs.nixlore.dev>
In-Reply-To: <534386@nixpkgs.nixlore.dev>
References: <534386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534386/commits/36cca9061f0e7450648689dc06a8b3c3661bd63e
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ultra-fast DNS resolver

https://github.com/blacklanternsecurity/blastdns
---
 .../python-modules/blastdns/default.nix       | 84 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 86 insertions(+)
 create mode 100644 pkgs/development/python-modules/blastdns/default.nix

diff --git a/pkgs/development/python-modules/blastdns/default.nix b/pkgs/development/python-modules/blastdns/default.nix
new file mode 100644
index 000000000000..77c7ea11b3ac
--- /dev/null
+++ b/pkgs/development/python-modules/blastdns/default.nix
@@ -0,0 +1,84 @@
+{
+  lib,
+  buildPythonPackage,
+  cargo,
+  fetchFromGitHub,
+  nix-update-script,
+  orjson,
+  pydantic,
+  pytest-asyncio,
+  pytestCheckHook,
+  rustc,
+  rustPlatform,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "blastdns";
+  version = "1.9.1-unstable-2026-04-15";
+  pyproject = true;
+
+  __structuredAttrs = true;
+
+  __darwinAllowLocalNetworking = true;
+
+  src = fetchFromGitHub {
+    owner = "blacklanternsecurity";
+    repo = "blastdns";
+    rev = "a35704b0ec2f6d800da8f85505bfff1893172869";
+    hash = "sha256-N0IbnKz/JdZogJhRHMNaZhhMt2LM9Vhs1ETLqeksE2k=";
+  };
+
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit (finalAttrs) pname version src;
+    hash = "sha256-wBC/T/XUSfxurujQy/B8zXxZthpUWczKT9qdnG4BK7w=";
+  };
+
+  build-system = [
+    cargo
+    rustPlatform.cargoSetupHook
+    rustPlatform.maturinBuildHook
+    rustc
+  ];
+
+  dependencies = [
+    orjson
+    pydantic
+  ];
+
+  nativeCheckInputs = [
+    pytest-asyncio
+    pytestCheckHook
+  ];
+
+  # Run tests outside the source package path so imports resolve to the
+  # installed wheel, which contains the compiled _native extension.
+  preCheck = ''
+    cd "$TMPDIR"
+    cp -r /build/source/blastdns/tests ./tests
+  '';
+
+  pytestFlags = [
+    "--import-mode=importlib"
+    "tests"
+  ];
+
+  disabledTests = [
+    # Tests requires host system DNS config files that are absent in sandboxed builds.
+    "test_get_system_resolvers"
+    "test_client_resolve"
+    "test_mock_matches_real_client"
+    "test_zone_transfer_success"
+    "test_zone_transfer_nonexistent_zone"
+  ];
+
+  pythonImportsCheck = [ "blastdns" ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Ultra-fast DNS resolver";
+    homepage = "https://github.com/blacklanternsecurity/blastdns";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 83f0e6b08cdb..0a7fe3a0c65c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2144,6 +2144,8 @@ self: super: with self; {
 
   blake3 = callPackage ../development/python-modules/blake3 { };
 
+  blastdns = callPackage ../development/python-modules/blastdns { };
+
   blasthttp = callPackage ../development/python-modules/blasthttp { };
 
   ble-serial = callPackage ../development/python-modules/ble-serial { };
