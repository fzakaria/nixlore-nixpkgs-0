From: "Marc Zander" <76619468+m4rc2a@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pyodata: init at 1.12.1
Date: Mon, 19 Oct 2026 22:43:42 +0000
Message-ID: <576151.patch.8b8448f1c4e3@nixpkgs.nixlore.dev>
In-Reply-To: <576151@nixpkgs.nixlore.dev>
References: <576151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576151/commits/8b8448f1c4e3e0952c57c173b52223a866d25368
X-GitHub-Login: m4rc2a
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyodata/default.nix        | 45 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 47 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyodata/default.nix

diff --git a/pkgs/development/python-modules/pyodata/default.nix b/pkgs/development/python-modules/pyodata/default.nix
new file mode 100644
index 000000000000..4b7fab8ef6ae
--- /dev/null
+++ b/pkgs/development/python-modules/pyodata/default.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  lxml,
+  httpx,
+  pytest-aiohttp,
+  pytestCheckHook,
+  requests,
+  responses,
+  respx,
+}:
+
+buildPythonPackage rec {
+  pname = "pyodata";
+  version = "1.12.1";
+  format = "setuptools";
+
+  src = fetchFromGitHub {
+    owner = "SAP";
+    repo = "python-pyodata";
+    tag = version;
+    hash = "sha256-OdpUDQDpX1xjw59mbbHpeMA+WN6mKn53QvNU63p3AF0=";
+  };
+
+  dependencies = [ lxml ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-aiohttp
+    requests
+    responses
+    httpx
+    respx
+  ];
+
+  pythonImportsCheck = [ "pyodata" ];
+
+  meta = {
+    description = "Enterprise ready Python OData client";
+    homepage = "https://github.com/SAP/python-pyodata";
+    license = lib.licenses.asl20;
+    maintainers = [ ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9caef2cbfdbd..4bbea701e0bc 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -15782,6 +15782,8 @@ self: super: with self; {
 
   pyoctoprintapi = callPackage ../development/python-modules/pyoctoprintapi { };
 
+  pyodata = callPackage ../development/python-modules/pyodata { };
+
   pyodbc = callPackage ../development/python-modules/pyodbc { };
 
   pyogg = callPackage ../development/python-modules/pyogg { };
