From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] python3Packages.tf-playwright-stealth: init at 1.2.2-unstable-2026-06-30
Date: Fri, 03 Jul 2026 08:46:56 +0000
Message-ID: <538059.patch.20701d54228d@nixpkgs.nixlore.dev>
In-Reply-To: <538059@nixpkgs.nixlore.dev>
References: <538059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538059/commits/20701d54228d74ede003b354b726e6cf89001774
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Module for using playwright stealthy

https://github.com/tinyfish-io/tf-playwright-stealth
---
 .../tf-playwright-stealth/default.nix         | 62 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 64 insertions(+)
 create mode 100644 pkgs/development/python-modules/tf-playwright-stealth/default.nix

diff --git a/pkgs/development/python-modules/tf-playwright-stealth/default.nix b/pkgs/development/python-modules/tf-playwright-stealth/default.nix
new file mode 100644
index 000000000000..3da1803b3b0b
--- /dev/null
+++ b/pkgs/development/python-modules/tf-playwright-stealth/default.nix
@@ -0,0 +1,62 @@
+{
+  lib,
+  buildPythonPackage,
+  fake-http-header,
+  fetchFromGitHub,
+  idna,
+  mockito,
+  playwright,
+  poetry-core,
+  pytestCheckHook,
+  urllib3,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "tf-playwright-stealth";
+  version = "1.2.2-unstable-2026-06-30";
+  pyproject = true;
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "tinyfish-io";
+    repo = "tf-playwright-stealth";
+    rev = "01b1b7a436edee4363a5d6f78f626a602550138b";
+    hash = "sha256-dUU0JqnEda0s6nVzJNmU1l536YZ05SI3DYhb7onuBwY=";
+  };
+
+  pythonRelaxDeps = [
+    "idna"
+    "urllib3"
+  ];
+
+  pythonRemoveDeps = [ "agentql" ];
+
+  build-system = [ poetry-core ];
+
+  dependencies = [
+    fake-http-header
+    idna
+    playwright
+    urllib3
+  ];
+
+  nativeCheckInputs = [
+    mockito
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [ "playwright_stealth" ];
+
+  disabledTestPaths = [
+    # Requires agentql
+    "tests/e2e/"
+  ];
+
+  meta = with lib; {
+    description = "Module for using playwright stealthy";
+    homepage = "https://github.com/tinyfish-io/tf-playwright-stealth";
+    license = licenses.mit;
+    maintainers = with maintainers; [ fab ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e1566f213be7..22bb66f98868 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -19878,6 +19878,8 @@ self: super: with self; {
 
   tf-keras = callPackage ../development/python-modules/tf-keras { };
 
+  tf-playwright-stealth = callPackage ../development/python-modules/tf-playwright-stealth { };
+
   tf2onnx = callPackage ../development/python-modules/tf2onnx { };
 
   tflearn = callPackage ../development/python-modules/tflearn { };
