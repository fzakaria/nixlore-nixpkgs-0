From: "Zeremonienmeister Berber Aab" <git@zmberber.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.simplicial: init at 1.0.1
Date: Mon, 30 Mar 2026 22:44:15 +0000
Message-ID: <505130.patch.882b21a6999c@nixpkgs.nixlore.dev>
In-Reply-To: <505130@nixpkgs.nixlore.dev>
References: <505130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505130/commits/882b21a6999c73cf2cfc832b3a8537b8939e16fa
X-GitHub-Login: zmberber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/simplicial/default.nix     | 48 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 50 insertions(+)
 create mode 100644 pkgs/development/python-modules/simplicial/default.nix

diff --git a/pkgs/development/python-modules/simplicial/default.nix b/pkgs/development/python-modules/simplicial/default.nix
new file mode 100644
index 000000000000..7ad6cb99a02e
--- /dev/null
+++ b/pkgs/development/python-modules/simplicial/default.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  wheel,
+  matplotlib,
+  numpy,
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "simplicial";
+  version = "1.0.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "simoninireland";
+    repo = "simplicial";
+    tag = "v${version}";
+    hash = "sha256-o9YoswTthqW+xMrIrSMscRPnqz9A0EGQMXlbuIZ0OWE=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    matplotlib
+    numpy
+  ];
+
+  pythonImportsCheck = [ "simplicial" ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  meta = {
+    changelog = "https://github.com/simoninireland/simplicial/blob/v${version}/HISTORY";
+    description = "Simplicial topology in Python";
+    homepage = "https://github.com/simoninireland/simplicial";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [
+      berber
+    ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b667a6235c6c..8e21fa803575 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -17696,6 +17696,8 @@ self: super: with self; {
 
   simplesqlite = callPackage ../development/python-modules/simplesqlite { };
 
+  simplicial = callPackage ../development/python-modules/simplicial { };
+
   simplisafe-python = callPackage ../development/python-modules/simplisafe-python { };
 
   simpy = callPackage ../development/python-modules/simpy { };
