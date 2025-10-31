From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/64] python3Packages.pysrdaligateway: init at 0.15.1
Date: Fri, 31 Oct 2025 22:50:26 +0000
Message-ID: <457380.patch.4519fa6c761c@nixpkgs.nixlore.dev>
In-Reply-To: <457380@nixpkgs.nixlore.dev>
References: <457380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457380/commits/4519fa6c761cb4efb16bbbc384c863e887cf1175
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pysrdaligateway/default.nix               | 48 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 50 insertions(+)
 create mode 100644 pkgs/development/python-modules/pysrdaligateway/default.nix

diff --git a/pkgs/development/python-modules/pysrdaligateway/default.nix b/pkgs/development/python-modules/pysrdaligateway/default.nix
new file mode 100644
index 000000000000..addd6a2cb38f
--- /dev/null
+++ b/pkgs/development/python-modules/pysrdaligateway/default.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  wheel,
+  cryptography,
+  paho-mqtt,
+  psutil,
+  pytestCheckHook,
+  pytest-asyncio,
+  pytest-cov,
+}:
+
+buildPythonPackage rec {
+  pname = "pysrdaligateway";
+  version = "0.15.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "maginawin";
+    repo = "PySrDaliGateway";
+    tag = "v${version}";
+    hash = "sha256-qPZxcGDSToFkkXBJKxo9OkcTBr4TZ9cFrcQwBTwKfy8=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    cryptography
+    paho-mqtt
+    psutil
+  ];
+
+  pythonImportsCheck = [ "PySrDaliGateway" ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  meta = {
+    changelog = "https://github.com/maginawin/PySrDaliGateway/releases/tag/${src.tag}";
+    description = "Python library for Sunricher DALI Gateway (EDA)";
+    homepage = "https://github.com/maginawin/PySrDaliGateway";
+    license = lib.licenses.asl20;
+    maintainers = [ lib.maintainers.dotlambda ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 8710e040d5bd..f8f0fc200956 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14438,6 +14438,8 @@ self: super: with self; {
 
   pysqueezebox = callPackage ../development/python-modules/pysqueezebox { };
 
+  pysrdaligateway = callPackage ../development/python-modules/pysrdaligateway { };
+
   pysrim = callPackage ../development/python-modules/pysrim { };
 
   pysrt = callPackage ../development/python-modules/pysrt { };
