From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/28] python3Packages.bloodhound-py: migrate to by-name
Date: Fri, 23 Jan 2026 01:28:41 +0000
Message-ID: <482889.patch.b00085d87bc2@nixpkgs.nixlore.dev>
In-Reply-To: <482889@nixpkgs.nixlore.dev>
References: <482889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482889/commits/b00085d87bc2e1ed06a590745ad894ad7b634d77
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bl/bloodhound-py/package.nix     |  4 ++
 pkgs/by-name/bl/bloodhound-py/unwrapped.nix   | 44 +++++++++++++++++++
 .../python-modules/bloodhound-py/default.nix  | 44 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 pkgs/top-level/python-packages.nix            |  2 +-
 5 files changed, 49 insertions(+), 47 deletions(-)
 create mode 100644 pkgs/by-name/bl/bloodhound-py/package.nix
 create mode 100644 pkgs/by-name/bl/bloodhound-py/unwrapped.nix
 delete mode 100644 pkgs/development/python-modules/bloodhound-py/default.nix

diff --git a/pkgs/by-name/bl/bloodhound-py/package.nix b/pkgs/by-name/bl/bloodhound-py/package.nix
new file mode 100644
index 000000000000..30deae304533
--- /dev/null
+++ b/pkgs/by-name/bl/bloodhound-py/package.nix
@@ -0,0 +1,4 @@
+{
+  python3Packages,
+}:
+python3Packages.toPythonApplication python3Packages.bloodhound-py
diff --git a/pkgs/by-name/bl/bloodhound-py/unwrapped.nix b/pkgs/by-name/bl/bloodhound-py/unwrapped.nix
new file mode 100644
index 000000000000..a7f71a1c241b
--- /dev/null
+++ b/pkgs/by-name/bl/bloodhound-py/unwrapped.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  buildPythonPackage,
+  dnspython,
+  fetchPypi,
+  impacket,
+  ldap3,
+  pycryptodome,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "bloodhound-py";
+  version = "1.9.0";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit version;
+    pname = "bloodhound";
+    hash = "sha256-n1+0jv73lrn2FMNhDVUPDJxgUATa2oRO4S5P7/xQyFw=";
+  };
+
+  nativeBuildInputs = [ setuptools ];
+
+  propagatedBuildInputs = [
+    dnspython
+    impacket
+    ldap3
+    pycryptodome
+  ];
+
+  # Module has no tests
+  doCheck = false;
+
+  pythonImportsCheck = [ "bloodhound" ];
+
+  meta = {
+    description = "Python based ingestor for BloodHound, based on Impacket";
+    mainProgram = "bloodhound-python";
+    homepage = "https://github.com/dirkjanm/BloodHound.py";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ exploitoverload ];
+  };
+}
diff --git a/pkgs/development/python-modules/bloodhound-py/default.nix b/pkgs/development/python-modules/bloodhound-py/default.nix
deleted file mode 100644
index a7f71a1c241b..000000000000
--- a/pkgs/development/python-modules/bloodhound-py/default.nix
+++ /dev/null
@@ -1,44 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  dnspython,
-  fetchPypi,
-  impacket,
-  ldap3,
-  pycryptodome,
-  setuptools,
-}:
-
-buildPythonPackage rec {
-  pname = "bloodhound-py";
-  version = "1.9.0";
-  pyproject = true;
-
-  src = fetchPypi {
-    inherit version;
-    pname = "bloodhound";
-    hash = "sha256-n1+0jv73lrn2FMNhDVUPDJxgUATa2oRO4S5P7/xQyFw=";
-  };
-
-  nativeBuildInputs = [ setuptools ];
-
-  propagatedBuildInputs = [
-    dnspython
-    impacket
-    ldap3
-    pycryptodome
-  ];
-
-  # Module has no tests
-  doCheck = false;
-
-  pythonImportsCheck = [ "bloodhound" ];
-
-  meta = {
-    description = "Python based ingestor for BloodHound, based on Impacket";
-    mainProgram = "bloodhound-python";
-    homepage = "https://github.com/dirkjanm/BloodHound.py";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ exploitoverload ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c862586c74c0..371c8b18ba2e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -275,8 +275,6 @@ with pkgs;
   # many more scenarios than just opengl now.
   cve = with python3Packages; toPythonApplication cvelib;
 
-  bloodhound-py = with python3Packages; toPythonApplication bloodhound-py;
-
   # Zip file format only allows times after year 1980, which makes e.g. Python
   # wheel building fail with:
   # ValueError: ZIP does not support timestamps before 1980
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 491b7cff7f85..ff5132351e68 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2158,7 +2158,7 @@ self: super: with self; {
 
   blocksat-cli = callPackage ../development/python-modules/blocksat-cli { };
 
-  bloodhound-py = callPackage ../development/python-modules/bloodhound-py { };
+  bloodhound-py = callPackage ../by-name/bl/bloodhound-py/unwrapped.nix { };
 
   bloodyad = callPackage ../development/python-modules/bloodyad { };
 
