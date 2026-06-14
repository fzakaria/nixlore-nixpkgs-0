From: =?utf-8?q?=E9=AA=91=E5=A3=AB=E5=A7=AC?= <2067834160@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.lark-oapi: init at 1.6.8
Date: Sun, 14 Jun 2026 02:47:37 +0000
Message-ID: <531542.patch.154a3f4b142d@nixpkgs.nixlore.dev>
In-Reply-To: <531542@nixpkgs.nixlore.dev>
References: <531542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531542/commits/154a3f4b142d3fb2bd61b1b48d48ca89e448314b
X-GitHub-Login: knightfemale
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

style: adjust formatting

Co-authored-by: Acid Bong <acidbong@tilde.club>
---
 .../python-modules/lark-oapi/default.nix      | 53 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 55 insertions(+)
 create mode 100644 pkgs/development/python-modules/lark-oapi/default.nix

diff --git a/pkgs/development/python-modules/lark-oapi/default.nix b/pkgs/development/python-modules/lark-oapi/default.nix
new file mode 100644
index 000000000000..bad1da3feed1
--- /dev/null
+++ b/pkgs/development/python-modules/lark-oapi/default.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  httpx,
+  pycryptodome,
+  pytest-asyncio,
+  pytestCheckHook,
+  requests,
+  requests-toolbelt,
+  websockets,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "lark-oapi";
+  version = "1.6.8";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "larksuite";
+    repo = "oapi-sdk-python";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-dFfg24TyCaGX+nu/HuD+UjHibdPMccn/X4V6SVdvO60=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    httpx
+    pycryptodome
+    requests
+    requests-toolbelt
+    websockets
+  ];
+
+  # websockets 16.0 is compatible despite the <16 metadata constraint
+  pythonRelaxDeps = [ "websockets" ];
+
+  nativeCheckInputs = [
+    pytest-asyncio
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [ "lark_oapi" ];
+
+  meta = {
+    description = "Larksuite development interface SDK";
+    homepage = "https://github.com/larksuite/oapi-sdk-python";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.knightfemale ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index a840615cf085..ec3a52d9865a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8686,6 +8686,8 @@ self: super: with self; {
 
   lark = callPackage ../development/python-modules/lark { };
 
+  lark-oapi = callPackage ../development/python-modules/lark-oapi { };
+
   laspy = callPackage ../development/python-modules/laspy { };
 
   lastversion = callPackage ../development/python-modules/lastversion { };
