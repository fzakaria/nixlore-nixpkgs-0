From: "monk3yd" <jegajardog@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.impit: init at 0.7.1
Date: Mon, 13 Oct 2025 03:38:37 +0000
Message-ID: <451542.patch.1f3ae303363f@nixpkgs.nixlore.dev>
In-Reply-To: <451542@nixpkgs.nixlore.dev>
References: <451542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451542/commits/1f3ae303363fa5255603ed57cc789f71514754c9
X-GitHub-Login: monk3yd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Impit
This is a Rust-based HTTP client required by the `crawlee` library.
---
 .../python-modules/impit/default.nix          | 67 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 69 insertions(+)
 create mode 100644 pkgs/development/python-modules/impit/default.nix

diff --git a/pkgs/development/python-modules/impit/default.nix b/pkgs/development/python-modules/impit/default.nix
new file mode 100644
index 000000000000..a88f89a2ce1d
--- /dev/null
+++ b/pkgs/development/python-modules/impit/default.nix
@@ -0,0 +1,67 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  rustPlatform,
+  cargo,
+  rustc,
+  perl,
+  pytestCheckHook,
+}:
+buildPythonPackage rec {
+  pname = "impit";
+  version = "0.7.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "apify";
+    repo = "impit";
+    tag = "py-${version}";
+    hash = "sha256-2PNxobTMFaxJCPKb8YFR576r3uzWpymDw6UF5xGj2OA=";
+  };
+
+  buildAndTestSubdir = "impit-python";
+
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit pname version src;
+    hash = "sha256-LH3cDn16VWSNk8xYk7l5AvnmoMk3dgdi+LSjq6vcAns=";
+  };
+
+  # The `http3` feature used by reqwest is unstable and requires this flag.
+  env.RUSTFLAGS = "--cfg reqwest_unstable";
+
+  nativeBuildInputs = [
+    rustPlatform.cargoSetupHook
+    rustPlatform.maturinBuildHook
+    cargo
+    rustc
+    perl # for openssl
+  ];
+
+  pythonImportsCheck = [ "impit" ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    # Reduce number of failed async_client_test.py tests,
+    # but still persists for some and for response_test.py
+    # pytest-asyncio
+  ];
+
+  # Disable tests that fail in the sandboxed build environment.
+  # - async_client_test.py: Both infra. errors.
+  # - basic_client_test.py: Fails with "impit.ConnectError: Failed to connect to the server" due to network restrictions.
+  # - response_test.py (test_setattr): Fail with "Failed: async def functions are not natively supported".
+  disabledTests = [
+    "async_client_test"
+    "basic_client_test"
+    "test_setattr"
+  ];
+
+  meta = {
+    description = "HTTP client with automatic browser fingerprint generation";
+    homepage = "https://github.com/apify/impit";
+    changelog = "https://github.com/apify/impit/releases/tag/${src.tag}";
+    licenses = lib.licenses.asl20;
+    maintainers = [ lib.maintainers.monk3yd ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index de7b3d5070c4..e2d7e0433279 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7070,6 +7070,8 @@ self: super: with self; {
 
   impacket = callPackage ../development/python-modules/impacket { };
 
+  impit = callPackage ../development/python-modules/impit { };
+
   import-expression = callPackage ../development/python-modules/import-expression { };
 
   importlab = callPackage ../development/python-modules/importlab { };
