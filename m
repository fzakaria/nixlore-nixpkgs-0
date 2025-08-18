From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pysesame: init at 1.0.2
Date: Mon, 18 Aug 2025 01:46:43 +0000
Message-ID: <434603.patch.2a859bfb6bbd@nixpkgs.nixlore.dev>
In-Reply-To: <434603@nixpkgs.nixlore.dev>
References: <434603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434603/commits/2a859bfb6bbd6ea48fc782caf03c231c6033a774
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pysesame2/default.nix      | 34 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 36 insertions(+)
 create mode 100644 pkgs/development/python-modules/pysesame2/default.nix

diff --git a/pkgs/development/python-modules/pysesame2/default.nix b/pkgs/development/python-modules/pysesame2/default.nix
new file mode 100644
index 000000000000..e98b9063cbc1
--- /dev/null
+++ b/pkgs/development/python-modules/pysesame2/default.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  requests,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "pysesame2";
+  version = "1.0.2";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-djKvmmYePdpcMt9bKkQyKsKAT5hhXMPJwC0EkfY8vWU=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [ requests ];
+
+  pythonImportsCheck = [ "pysesame2" ];
+
+  # No tests in repository
+  doCheck = false;
+
+  meta = {
+    description = "Python API for Sesame Smartlock made by CANDY HOUSE";
+    homepage = "https://github.com/yagami-cerberus/pysesame2";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.jamiemagee ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 897ed22dd676..c59958ad6c73 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13958,6 +13958,8 @@ self: super: with self; {
 
   pyseries = callPackage ../development/python-modules/pyseries { };
 
+  pysesame2 = callPackage ../development/python-modules/pysesame2 { };
+
   pyseventeentrack = callPackage ../development/python-modules/pyseventeentrack { };
 
   pysftp = callPackage ../development/python-modules/pysftp { };
