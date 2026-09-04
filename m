From: "eymeric" <hatchchien@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] pycryptotools: init at 0.4.1
Date: Fri, 04 Sep 2026 01:51:06 +0000
Message-ID: <559720.patch.0c81f4387d43@nixpkgs.nixlore.dev>
In-Reply-To: <559720@nixpkgs.nixlore.dev>
References: <559720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559720/commits/0c81f4387d43909d8fc0d419ad973c5e26ed0bd3
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pycryptotools/default.nix  | 67 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 69 insertions(+)
 create mode 100644 pkgs/development/python-modules/pycryptotools/default.nix

diff --git a/pkgs/development/python-modules/pycryptotools/default.nix b/pkgs/development/python-modules/pycryptotools/default.nix
new file mode 100644
index 000000000000..6781a984bae0
--- /dev/null
+++ b/pkgs/development/python-modules/pycryptotools/default.nix
@@ -0,0 +1,67 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  base58,
+  cashaddress,
+  pbkdf2,
+  pyperclip,
+  requests,
+  setuptools,
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "pycryptotools";
+  version = "0.4.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "Toporin";
+    repo = "pybitcointools";
+    tag = "v${version}";
+    hash = "sha256-6INyD24OVcIYDiWK9/bHAIh9crpeJBDLeUqQ9+P24HM=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  pythonRelaxDeps = [
+    "requests"
+  ];
+
+  dependencies = [
+    base58
+    cashaddress
+    pbkdf2
+    pyperclip
+    requests
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  enabledTestPaths = [
+    "test.py"
+    "test_logging.py"
+    "test_satodime.py"
+  ];
+
+  disabledTests = [
+    # Requires network access to external block explorers
+    "test_explorer"
+  ];
+
+  pythonImportsCheck = [
+    "pycryptotools"
+  ];
+
+  meta = {
+    description = "Python library for Crypto coins signatures and transactions";
+    homepage = "https://github.com/Toporin/pybitcointools";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ eymeric ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index fae408a16c86..73bd48ae47d7 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14843,6 +14843,8 @@ self: super: with self; {
 
   pycryptodomex = callPackage ../development/python-modules/pycryptodomex { };
 
+  pycryptotools = callPackage ../development/python-modules/pycryptotools { };
+
   pycsdr = callPackage ../development/python-modules/pycsdr { };
 
   pycsspeechtts = callPackage ../development/python-modules/pycsspeechtts { };
