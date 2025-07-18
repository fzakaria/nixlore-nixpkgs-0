From: "Pavol Rusnak" <pavol@rusnak.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] python3Packages.electrum-aionostr: init at 0.0.11
Date: Fri, 18 Jul 2025 10:37:21 +0000
Message-ID: <426336.patch.6d47c0b06009@nixpkgs.nixlore.dev>
In-Reply-To: <426336@nixpkgs.nixlore.dev>
References: <426336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426336/commits/6d47c0b06009051da70f8e0f2938ed5b7d6176ab
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../electrum-aionostr/default.nix             | 52 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 54 insertions(+)
 create mode 100644 pkgs/development/python-modules/electrum-aionostr/default.nix

diff --git a/pkgs/development/python-modules/electrum-aionostr/default.nix b/pkgs/development/python-modules/electrum-aionostr/default.nix
new file mode 100644
index 000000000000..8fd18b50d89b
--- /dev/null
+++ b/pkgs/development/python-modules/electrum-aionostr/default.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  setuptools,
+  aiohttp,
+  aiohttp-socks,
+  aiorpcx,
+  cryptography,
+  electrum-ecc,
+  click,
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "electrum-aionostr";
+  version = "0.0.11";
+  pyproject = true;
+  build-system = [ setuptools ];
+
+  src = fetchPypi {
+    pname = "electrum_aionostr";
+    inherit version;
+    hash = "sha256-DusdAeVdS6ssEWJolloLLBFJBlnpaf2GTEUxBFWLz4E=";
+  };
+
+  dependencies = [
+    aiohttp
+    aiohttp-socks
+    aiorpcx
+    cryptography
+    electrum-ecc
+  ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  checkInputs = [ click ];
+
+  pythonImportsCheck = [ "electrum_aionostr" ];
+
+  disabledTests = [
+    # command line interface is broken
+    "test_command_line_interface"
+  ];
+
+  meta = with lib; {
+    description = "Asyncio nostr client";
+    homepage = "https://github.com/spesmilo/electrum-aionostr";
+    license = licenses.bsd3;
+    maintainers = [ ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 0b0b04cb322e..ce7c238682dc 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4549,6 +4549,8 @@ self: super: with self; {
 
   elasticsearchdsl = self.elasticsearch-dsl;
 
+  electrum-aionostr = callPackage ../development/python-modules/electrum-aionostr { };
+
   electrum-ecc = callPackage ../development/python-modules/electrum-ecc { };
 
   elegy = callPackage ../development/python-modules/elegy { };
