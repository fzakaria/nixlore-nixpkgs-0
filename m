From: "hensoko" <hensoko@gssws.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.smllib: init at 1.7
Date: Mon, 16 Feb 2026 00:40:09 +0000
Message-ID: <490880.patch.6fcf6f4cb992@nixpkgs.nixlore.dev>
In-Reply-To: <490880@nixpkgs.nixlore.dev>
References: <490880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490880/commits/6fcf6f4cb9920f66b9b494ba90c70022650400d2
X-GitHub-Login: hensoko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/smllib/default.nix         | 36 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 38 insertions(+)
 create mode 100644 pkgs/development/python-modules/smllib/default.nix

diff --git a/pkgs/development/python-modules/smllib/default.nix b/pkgs/development/python-modules/smllib/default.nix
new file mode 100644
index 000000000000..5be938e5e46b
--- /dev/null
+++ b/pkgs/development/python-modules/smllib/default.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+
+  buildPythonPackage,
+  fetchFromGitHub,
+  pytestCheckHook,
+  setuptools,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "smllib";
+  version = "1.7";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "spacemanspiff2007";
+    repo = "smllib";
+    tag = finalAttrs.version;
+    hash = "sha256-jf9AFjt9xDg4DFYzdoL7rQdo/WdkM4km8fDdzVfbN5E=";
+  };
+
+  build-system = [ setuptools ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+  pythonImportsCheck = [
+    "smllib"
+  ];
+
+  meta = {
+    description = "Library to parse SML byte streams";
+    homepage = "https://github.com/spacemanspiff2007/SmlLib";
+    changelog = "https://github.com/spacemanspiff2007/SmlLib/releases/tag/${finalAttrs.version}";
+    license = lib.licenses.gpl3;
+    maintainers = with lib.maintainers; [ hensoko ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9a84b34e2e7a..b8b9412eda7a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -17599,6 +17599,8 @@ self: super: with self; {
 
   smhi-pkg = callPackage ../development/python-modules/smhi-pkg { };
 
+  smllib = callPackage ../development/python-modules/smllib { };
+
   smmap = callPackage ../development/python-modules/smmap { };
 
   smoke-zephyr = callPackage ../development/python-modules/smoke-zephyr { };
