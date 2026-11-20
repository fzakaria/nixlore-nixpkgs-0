From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.aiohpprinter: init at 3.1.0
Date: Fri, 20 Nov 2026 22:08:04 +0000
Message-ID: <591031.patch.286a203b4ee8@nixpkgs.nixlore.dev>
In-Reply-To: <591031@nixpkgs.nixlore.dev>
References: <591031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591031/commits/286a203b4ee8f45819c62f52715e9a932ee0c522
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/aiohpprinter/default.nix   | 61 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 63 insertions(+)
 create mode 100644 pkgs/development/python-modules/aiohpprinter/default.nix

diff --git a/pkgs/development/python-modules/aiohpprinter/default.nix b/pkgs/development/python-modules/aiohpprinter/default.nix
new file mode 100644
index 000000000000..eea008c536fa
--- /dev/null
+++ b/pkgs/development/python-modules/aiohpprinter/default.nix
@@ -0,0 +1,61 @@
+{
+  lib,
+  aiohttp,
+  anyio,
+  buildPythonPackage,
+  defusedxml,
+  fetchFromGitHub,
+  pytest-cov-stub,
+  pytestCheckHook,
+  pythonOlder,
+  setuptools,
+  wheel,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "aiohpprinter";
+  version = "3.1.0";
+  pyproject = true;
+
+  disabled = pythonOlder "3.12";
+
+  src = fetchFromGitHub {
+    owner = "chemelli74";
+    repo = "aiohpprinter";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-A1bO9XlZ853QEOX9xP16CE/QYeb7kj+gtkPxm20psaM=";
+  };
+
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "setuptools>=84.2.1" "setuptools"
+  '';
+
+  build-system = [
+    setuptools
+    wheel
+  ];
+
+  dependencies = [
+    aiohttp
+    defusedxml
+  ];
+
+  nativeCheckInputs = [
+    anyio
+    pytest-cov-stub
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [ "aiohpprinter" ];
+
+  __darwinAllowLocalNetworking = true;
+
+  meta = {
+    description = "Python library to get information from HP printers";
+    homepage = "https://github.com/chemelli74/aiohpprinter";
+    changelog = "https://github.com/chemelli74/aiohpprinter/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = [ lib.maintainers.jamiemagee ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index a6b870ea0ef8..b7ab51bcd94e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -348,6 +348,8 @@ self: super: with self; {
 
   aiohortos = callPackage ../development/python-modules/aiohortos { };
 
+  aiohpprinter = callPackage ../development/python-modules/aiohpprinter { };
+
   aiohttp = callPackage ../development/python-modules/aiohttp { };
 
   aiohttp-apispec = callPackage ../development/python-modules/aiohttp-apispec { };
