From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.workos: init at 10.9.0
Date: Thu, 26 Nov 2026 00:17:06 +0000
Message-ID: <593360.patch.1b5d0d4c1c18@nixpkgs.nixlore.dev>
In-Reply-To: <593360@nixpkgs.nixlore.dev>
References: <593360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593360/commits/1b5d0d4c1c18b03b215478ed2bd43cb6fd3bebdb
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Python SDK for interacting with the WorkOS API

https://github.com/workos/workos-python
---
 .../python-modules/workos/default.nix         | 52 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 54 insertions(+)
 create mode 100644 pkgs/development/python-modules/workos/default.nix

diff --git a/pkgs/development/python-modules/workos/default.nix b/pkgs/development/python-modules/workos/default.nix
new file mode 100644
index 000000000000..88ccb52bb463
--- /dev/null
+++ b/pkgs/development/python-modules/workos/default.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  buildPythonPackage,
+  cryptography,
+  fetchFromGitHub,
+  httpx2,
+  nix-update-script,
+  pyjwt,
+  pytest-asyncio,
+  pytestCheckHook,
+  typing-extensions,
+  uv-build,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "workos";
+  version = "10.9.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "workos";
+    repo = "workos-python";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-NF7D93EhquwdnPd2mQpgRhXnaT5lLoTJx+CGMMKAkXc=";
+  };
+
+  build-system = [ uv-build ];
+
+  dependencies = [
+    cryptography
+    httpx2
+    pyjwt
+    typing-extensions
+  ];
+
+  nativeCheckInputs = [
+    pytest-asyncio
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [ "workos" ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Python SDK for interacting with the WorkOS API";
+    homepage = "https://github.com/workos/workos-python";
+    changelog = "https://github.com/workos/workos-python/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b7121237a7df..b780fb3e49f1 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -23109,6 +23109,8 @@ self: super: with self; {
 
   wordninja = callPackage ../development/python-modules/wordninja { };
 
+  workos = callPackage ../development/python-modules/workos { };
+
   world-bank-data = callPackage ../development/python-modules/world-bank-data { };
 
   wrapcco = callPackage ../development/python-modules/wrapcco { };
