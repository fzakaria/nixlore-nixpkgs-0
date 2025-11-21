From: "provokateurin" <kate@provokateurin.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] python3Packages.apeye: init at 1.4.1
Date: Fri, 21 Nov 2025 18:05:59 +0000
Message-ID: <463822.patch.0899bab49672@nixpkgs.nixlore.dev>
In-Reply-To: <463822@nixpkgs.nixlore.dev>
References: <463822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463822/commits/0899bab49672bfc8b81368ef02363c0472c05bb5
X-GitHub-Login: provokateurin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/apeye/default.nix          | 39 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 41 insertions(+)
 create mode 100644 pkgs/development/python-modules/apeye/default.nix

diff --git a/pkgs/development/python-modules/apeye/default.nix b/pkgs/development/python-modules/apeye/default.nix
new file mode 100644
index 000000000000..e35db7a04ab5
--- /dev/null
+++ b/pkgs/development/python-modules/apeye/default.nix
@@ -0,0 +1,39 @@
+{
+  buildPythonPackage,
+  fetchPypi,
+  flit-core,
+  apeye-core,
+  domdf-python-tools,
+  platformdirs,
+  requests,
+  lib,
+}:
+buildPythonPackage rec {
+  pname = "apeye";
+  version = "1.4.1";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit version;
+    pname = "apeye";
+    hash = "sha256-FOpUL61onjv9vaIYmjVKSQjpCu5L+EwVq3XWhFPXajY=";
+  };
+
+  build-system = [ flit-core ];
+
+  dependencies = [
+    apeye-core
+    domdf-python-tools
+    platformdirs
+    requests
+  ];
+
+  pythonImportsCheck = [ "apeye" ];
+
+  meta = {
+    description = "Handy tools for working with URLs and APIs";
+    homepage = "https://github.com/domdfcoding/apeye";
+    license = lib.licenses.gpl3Plus;
+    maintainers = [ ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 2ebb31fc32b0..e4a9f53b0cde 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -778,6 +778,8 @@ self: super: with self; {
 
   apcaccess = callPackage ../development/python-modules/apcaccess { };
 
+  apeye = callPackage ../development/python-modules/apeye { };
+
   apeye-core = callPackage ../development/python-modules/apeye-core { };
 
   apipkg = callPackage ../development/python-modules/apipkg { };
