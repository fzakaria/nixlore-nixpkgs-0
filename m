From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.asusrouter: init at 1.18.2
Date: Thu, 14 Aug 2025 12:33:38 +0000
Message-ID: <433648.patch.1727b4e14bf8@nixpkgs.nixlore.dev>
In-Reply-To: <433648@nixpkgs.nixlore.dev>
References: <433648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433648/commits/1727b4e14bf8404ec27d548cc381e6fdac86d72d
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

API wrapper for communication with ASUSWRT-powered routers using
HTTP protocol

https://github.com/Vaskivskyi/asusrouter
---
 .../python-modules/asusrouter/default.nix     | 52 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 54 insertions(+)
 create mode 100644 pkgs/development/python-modules/asusrouter/default.nix

diff --git a/pkgs/development/python-modules/asusrouter/default.nix b/pkgs/development/python-modules/asusrouter/default.nix
new file mode 100644
index 000000000000..75059262071c
--- /dev/null
+++ b/pkgs/development/python-modules/asusrouter/default.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  aiohttp,
+  pytest-asyncio,
+  pytestCheckHook,
+  urllib3,
+  xmltodict,
+}:
+
+buildPythonPackage rec {
+  pname = "asusrouter";
+  version = "1.18.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "Vaskivskyi";
+    repo = "asusrouter";
+    tag = version;
+    hash = "sha256-8kETQKvPwURyEabK/g8Ub+aLcPPTRs0FFWbSNU4jJZc=";
+  };
+
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "setuptools==80.9.0" "setuptools"
+  '';
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    aiohttp
+    urllib3
+    xmltodict
+  ];
+
+  nativeCheckInputs = [
+    pytest-asyncio
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [ "asusrouter" ];
+
+  meta = {
+    description = "API wrapper for communication with ASUSWRT-powered routers using HTTP protocol";
+    homepage = "https://github.com/Vaskivskyi/asusrouter";
+    changelog = "https://github.com/Vaskivskyi/asusrouter/releases/tag/${src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 075037751fe6..a9aa78b2d134 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1007,6 +1007,8 @@ self: super: with self; {
 
   astunparse = callPackage ../development/python-modules/astunparse { };
 
+  asusrouter = callPackage ../development/python-modules/asusrouter { };
+
   asyauth = callPackage ../development/python-modules/asyauth { };
 
   asyauth-bad = callPackage ../development/python-modules/asyauth-bad { };
