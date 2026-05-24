From: "Nico Felbinger" <nico@felbinger.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] python3Packages.pydriller: init at 2.9
Date: Sun, 24 May 2026 20:21:07 +0000
Message-ID: <523753.patch.ff58fc0279c8@nixpkgs.nixlore.dev>
In-Reply-To: <523753@nixpkgs.nixlore.dev>
References: <523753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523753/commits/ff58fc0279c8051ac8f3695d40abc348337f0077
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pydriller/default.nix      | 48 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 50 insertions(+)
 create mode 100644 pkgs/development/python-modules/pydriller/default.nix

diff --git a/pkgs/development/python-modules/pydriller/default.nix b/pkgs/development/python-modules/pydriller/default.nix
new file mode 100644
index 000000000000..c5c5c38a438f
--- /dev/null
+++ b/pkgs/development/python-modules/pydriller/default.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  pytestCheckHook,
+
+  # dependencies
+  gitpython,
+  pytz,
+  types-pytz,
+  lizard,
+}:
+
+buildPythonPackage rec {
+  pname = "pydriller";
+  version = "2.9";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "ishepard";
+    repo = "pydriller";
+    tag = version;
+    hash = "sha256-Al81olowYgN/8xIh6ForQHibgy4qy5ivh7YJGm+lGIE=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    gitpython
+    pytz
+    types-pytz
+    lizard
+  ];
+
+  # require internet access
+  doChecks = false;
+
+  pythonImportsCheck = [ "pydriller" ];
+
+  meta = {
+    description = "Python Framework to analyse Git repositories";
+    homepage = "https://pydriller.readthedocs.io/en/latest/";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ felbinger ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index be58860beaa4..988c9512f348 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13855,6 +13855,8 @@ self: super: with self; {
 
   pydrawise = callPackage ../development/python-modules/pydrawise { };
 
+  pydriller = callPackage ../development/python-modules/pydriller { };
+
   pydrive2 = callPackage ../development/python-modules/pydrive2 { };
 
   pydroid-ipcam = callPackage ../development/python-modules/pydroid-ipcam { };
