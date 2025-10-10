From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.python-path: init at 0.1.3
Date: Fri, 10 Oct 2025 17:09:39 +0000
Message-ID: <450740.patch.6079ac3b0f42@nixpkgs.nixlore.dev>
In-Reply-To: <450740@nixpkgs.nixlore.dev>
References: <450740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450740/commits/6079ac3b0f42dfc91014803e1aa7303b6f7afbb6
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/python-path/default.nix    | 33 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 35 insertions(+)
 create mode 100644 pkgs/development/python-modules/python-path/default.nix

diff --git a/pkgs/development/python-modules/python-path/default.nix b/pkgs/development/python-modules/python-path/default.nix
new file mode 100644
index 000000000000..6ed6e7a323eb
--- /dev/null
+++ b/pkgs/development/python-modules/python-path/default.nix
@@ -0,0 +1,33 @@
+{
+  buildPythonPackage,
+  fetchPypi,
+  lib,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "python-path";
+  version = "0.1.3";
+  pyproject = true;
+
+  # no tags on GitHub
+  src = fetchPypi {
+    pname = "python_path";
+    inherit version;
+    hash = "sha256-ti2arB2k2u4/A27QiFMs+LaGZtOqEDVn3CK2U5MWyLM=";
+  };
+
+  build-system = [ setuptools ];
+
+  pythonImportsCheck = [ "python_path" ];
+
+  # upstream has no tests
+  doCheck = false;
+
+  meta = {
+    description = "Clean way to import scripts on other folders via a context manager";
+    homepage = "https://github.com/cgarciae/python_path";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.dotlambda ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 4703021f89a8..7e684ac2766c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -15064,6 +15064,8 @@ self: super: with self; {
 
   python-pam = callPackage ../development/python-modules/python-pam { inherit (pkgs) pam; };
 
+  python-path = callPackage ../development/python-modules/python-path { };
+
   python-periphery = callPackage ../development/python-modules/python-periphery { };
 
   python-picnic-api2 = callPackage ../development/python-modules/python-picnic-api2 { };
