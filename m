From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.dpapi-ng: init at 0.2.0
Date: Mon, 31 Aug 2026 10:34:09 +0000
Message-ID: <558345.patch.6be282eb9438@nixpkgs.nixlore.dev>
In-Reply-To: <558345@nixpkgs.nixlore.dev>
References: <558345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558345/commits/6be282eb94384f277d2aa9dd3819e96da169bafe
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Python DPAPI NG Decryptor for non-Windows Platforms

https://github.com/jborean93/dpapi-ng
---
 .../python-modules/dpapi-ng/default.nix       | 56 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 58 insertions(+)
 create mode 100644 pkgs/development/python-modules/dpapi-ng/default.nix

diff --git a/pkgs/development/python-modules/dpapi-ng/default.nix b/pkgs/development/python-modules/dpapi-ng/default.nix
new file mode 100644
index 000000000000..fdb7a2d45487
--- /dev/null
+++ b/pkgs/development/python-modules/dpapi-ng/default.nix
@@ -0,0 +1,56 @@
+{
+  lib,
+  buildPythonPackage,
+  cryptography,
+  dnspython,
+  fetchFromGitHub,
+  nix-update-script,
+  pyspnego,
+  pytest-asyncio,
+  pytestCheckHook,
+  setuptools,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "dpapi-ng";
+  version = "0.2.0";
+  pyproject = true;
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "jborean93";
+    repo = "dpapi-ng";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-1GeayLsY9qGwlfEbkLbyi524MAKEmb/F1fzQ0jzrzF8=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    cryptography
+    dnspython
+    pyspnego
+  ];
+
+  optional-dependencies = {
+    kerberos = [ pyspnego ];
+  };
+
+  nativeCheckInputs = [
+    pytest-asyncio
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [ "dpapi_ng" ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Python DPAPI NG Decryptor for non-Windows Platforms";
+    homepage = "https://github.com/jborean93/dpapi-ng";
+    changelog = "https://github.com/jborean93/dpapi-ng/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 7866ac047f7b..42c9a5e594c9 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5144,6 +5144,8 @@ self: super: with self; {
 
   doxmlparser = callPackage ../development/python-modules/doxmlparser { };
 
+  dpapi-ng = callPackage ../development/python-modules/dpapi-ng { };
+
   dparse = callPackage ../development/python-modules/dparse { };
 
   dparse2 = callPackage ../development/python-modules/dparse2 { };
