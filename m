From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.baidu-aip: init at 4.16.1
Date: Mon, 11 Aug 2025 03:59:14 +0000
Message-ID: <432691.patch.69df914cf951@nixpkgs.nixlore.dev>
In-Reply-To: <432691@nixpkgs.nixlore.dev>
References: <432691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432691/commits/69df914cf951a6679d6be332a995508d3a9d9ae8
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/baidu-aip/default.nix      | 39 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 41 insertions(+)
 create mode 100644 pkgs/development/python-modules/baidu-aip/default.nix

diff --git a/pkgs/development/python-modules/baidu-aip/default.nix b/pkgs/development/python-modules/baidu-aip/default.nix
new file mode 100644
index 000000000000..c8fc92da521d
--- /dev/null
+++ b/pkgs/development/python-modules/baidu-aip/default.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  setuptools,
+  chardet,
+  requests,
+}:
+
+buildPythonPackage rec {
+  pname = "baidu-aip";
+  version = "4.16.1";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-zNYjEVVwhqFAR7w7CR3rWYefUZcM+sPZ87KYfDDLxN0=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    chardet
+    requests
+  ];
+
+  # Package has no tests
+  doCheck = false;
+
+  pythonImportsCheck = [ "aip" ];
+
+  meta = {
+    description = "Baidu AI Platform SDK for Python";
+    homepage = "https://github.com/Baidu-AIP/python-sdk";
+    changelog = "https://github.com/Baidu-AIP/python-sdk/releases";
+    license = lib.licenses.asl20;
+    maintainers = [ lib.maintainers.jamiemagee ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 39a62538ad78..8f925b087aaf 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1655,6 +1655,8 @@ self: super: with self; {
 
   bagit = callPackage ../development/python-modules/bagit { };
 
+  baidu-aip = callPackage ../development/python-modules/baidu-aip { };
+
   baize = callPackage ../development/python-modules/baize { };
 
   bambi = callPackage ../development/python-modules/bambi { };
