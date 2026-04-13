From: "Jasper Chan" <jasperchan515@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.license: init at 0.1a3
Date: Mon, 13 Apr 2026 05:01:45 +0000
Message-ID: <509455.patch.b9f1850f12ba@nixpkgs.nixlore.dev>
In-Reply-To: <509455@nixpkgs.nixlore.dev>
References: <509455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509455/commits/b9f1850f12ba291fa0f1bac0463496bc917e9e36
X-GitHub-Login: Gigahawk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/license/default.nix        | 43 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 45 insertions(+)
 create mode 100644 pkgs/development/python-modules/license/default.nix

diff --git a/pkgs/development/python-modules/license/default.nix b/pkgs/development/python-modules/license/default.nix
new file mode 100644
index 000000000000..b0695424c57a
--- /dev/null
+++ b/pkgs/development/python-modules/license/default.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  jinja2,
+  pytestCheckHook,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "license";
+  version = "0.1a3";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "hroncok";
+    repo = "license";
+    tag = "v${version}";
+    hash = "sha256-T0J54Xq5cBn+zY9mV/rw9AFv97pnOJa+E5mmlkdhi4Y=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    jinja2
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [ "license" ];
+
+  meta = {
+    description = "Python library that encapsulates free software licenses";
+    homepage = "https://github.com/hroncok/license";
+    changelog = "https://github.com/hroncok/license/releases/tag/${src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      gigahawk
+    ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index a9dd0eda53f7..23d72574eb27 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8923,6 +8923,8 @@ self: super: with self; {
 
   liccheck = callPackage ../development/python-modules/liccheck { };
 
+  license = callPackage ../development/python-modules/license { };
+
   license-expression = callPackage ../development/python-modules/license-expression { };
 
   lida = callPackage ../development/python-modules/lida { };
