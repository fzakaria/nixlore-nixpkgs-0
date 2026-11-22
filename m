From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pyasyncialarm: init at 3.1.1
Date: Sun, 22 Nov 2026 23:30:59 +0000
Message-ID: <591903.patch.83ffc706eea0@nixpkgs.nixlore.dev>
In-Reply-To: <591903@nixpkgs.nixlore.dev>
References: <591903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591903/commits/83ffc706eea05f3eeadaf7828ead280140f5a7d8
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyasyncialarm/default.nix  | 57 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 59 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyasyncialarm/default.nix

diff --git a/pkgs/development/python-modules/pyasyncialarm/default.nix b/pkgs/development/python-modules/pyasyncialarm/default.nix
new file mode 100644
index 000000000000..f3f5274020a7
--- /dev/null
+++ b/pkgs/development/python-modules/pyasyncialarm/default.nix
@@ -0,0 +1,57 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  wheel,
+  dicttoxml2,
+  xmltodict,
+  pytest-asyncio,
+  pytestCheckHook,
+  pythonOlder,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "pyasyncialarm";
+  version = "3.1.1";
+  pyproject = true;
+
+  disabled = pythonOlder "3.14";
+
+  src = fetchFromGitHub {
+    owner = "bigmoby";
+    repo = "pyasyncialarm";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-YcmJS/0BGgWuDZOR1tlECSr4CeW4+T5AnboDjDP/K08=";
+  };
+
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "setuptools==84.0.0" "setuptools"
+  '';
+
+  build-system = [
+    setuptools
+    wheel
+  ];
+
+  dependencies = [
+    dicttoxml2
+    xmltodict
+  ];
+
+  nativeCheckInputs = [
+    pytest-asyncio
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [ "pyasyncialarm" ];
+
+  meta = {
+    description = "Simple library to interface with iAlarm systems, built for use with Home Assistant";
+    homepage = "https://github.com/bigmoby/pyasyncialarm";
+    changelog = "https://github.com/bigmoby/pyasyncialarm/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = [ lib.maintainers.jamiemagee ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index a6c7a7b0cc87..6b5f8b524515 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14764,6 +14764,8 @@ self: super: with self; {
 
   pyasynchat = callPackage ../development/python-modules/pyasynchat { };
 
+  pyasyncialarm = callPackage ../development/python-modules/pyasyncialarm { };
+
   pyasyncore = callPackage ../development/python-modules/pyasyncore { };
 
   pyatag = callPackage ../development/python-modules/pyatag { };
