From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.pybreaker: init at 1.4.1
Date: Tue, 09 Dec 2025 17:42:36 +0000
Message-ID: <469358.patch.c201188517aa@nixpkgs.nixlore.dev>
In-Reply-To: <469358@nixpkgs.nixlore.dev>
References: <469358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469358/commits/c201188517aa3480d04d902a634a9344e06545a9
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pybreaker/default.nix      | 42 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 44 insertions(+)
 create mode 100644 pkgs/development/python-modules/pybreaker/default.nix

diff --git a/pkgs/development/python-modules/pybreaker/default.nix b/pkgs/development/python-modules/pybreaker/default.nix
new file mode 100644
index 000000000000..e3c5f20c7ee3
--- /dev/null
+++ b/pkgs/development/python-modules/pybreaker/default.nix
@@ -0,0 +1,42 @@
+{
+  buildPythonPackage,
+  fakeredis,
+  fetchFromGitHub,
+  flit-core,
+  lib,
+  pybreaker,
+  pytestCheckHook,
+  redis,
+  tornado,
+}:
+
+buildPythonPackage rec {
+  pname = "pybreaker";
+  version = "1.4.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "danielfm";
+    repo = "pybreaker";
+    tag = "v${version}";
+    hash = "sha256-Cxer6EDfi4fvs7XENwpUUMcCiRX6eDNJz0s57l9U+zQ=";
+  };
+
+  build-system = [ flit-core ];
+
+  pythonImportsCheck = [ "pybreaker" ];
+
+  nativeCheckInputs = [
+    fakeredis
+    pytestCheckHook
+    tornado
+  ];
+
+  meta = {
+    changelog = "https://github.com/danielfm/pybreaker/blob/${src.tag}/CHANGELOG";
+    description = "Python implementation of the Circuit Breaker pattern";
+    homepage = "https://github.com/danielfm/pybreaker";
+    license = lib.licenses.bsd3;
+    maintainers = [ lib.maintainers.dotlambda ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 85382c4d8fad..25be14519ee0 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13073,6 +13073,8 @@ self: super: with self; {
 
   pybravia = callPackage ../development/python-modules/pybravia { };
 
+  pybreaker = callPackage ../development/python-modules/pybreaker { };
+
   pybrowserid = callPackage ../development/python-modules/pybrowserid { };
 
   pybrowsers = callPackage ../development/python-modules/pybrowsers { };
