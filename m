From: "Marvin Ludwig" <kontakt@marvinludwig.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] bloodhound-ce-python: init at 1.8.0
Date: Wed, 24 Sep 2025 15:40:51 +0000
Message-ID: <445823.patch.eff98bfcd1d1@nixpkgs.nixlore.dev>
In-Reply-To: <445823@nixpkgs.nixlore.dev>
References: <445823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445823/commits/eff98bfcd1d145202c67b8eec8dd1de9f4c60526
X-GitHub-Login: Marv963
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../bloodhound-ce-py/default.nix              | 44 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 48 insertions(+)
 create mode 100644 pkgs/development/python-modules/bloodhound-ce-py/default.nix

diff --git a/pkgs/development/python-modules/bloodhound-ce-py/default.nix b/pkgs/development/python-modules/bloodhound-ce-py/default.nix
new file mode 100644
index 000000000000..eac78d258e7c
--- /dev/null
+++ b/pkgs/development/python-modules/bloodhound-ce-py/default.nix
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
+  pname = "bloodhound-ce-py";
+  version = "1.8.0";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit version;
+    pname = "bloodhound_ce";
+    hash = "sha256-9mPWGB4qGrjenVeUgBFmLipHiA2MrKm4U2mn767ROnA=";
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
+  meta = with lib; {
+    description = "Python based ingestor for BloodHound (Community Edition), based on Impacket";
+    mainProgram = "bloodhound-ce-python";
+    homepage = "https://github.com/dirkjanm/BloodHound.py";
+    license = licenses.mit;
+    maintainers = with maintainers; [ marv963 ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0a95aa07adee..edc0a4e4c74a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -290,6 +290,8 @@ with pkgs;
 
   bloodhound-py = with python3Packages; toPythonApplication bloodhound-py;
 
+  bloodhound-ce-py = with python3Packages; toPythonApplication bloodhound-ce-py;
+
   # Zip file format only allows times after year 1980, which makes e.g. Python
   # wheel building fail with:
   # ValueError: ZIP does not support timestamps before 1980
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 4f0135c1ca6d..478ce8f6ecec 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2023,6 +2023,8 @@ self: super: with self; {
 
   blocksat-cli = callPackage ../development/python-modules/blocksat-cli { };
 
+  bloodhound-ce-py = callPackage ../development/python-modules/bloodhound-ce-py { };
+
   bloodhound-py = callPackage ../development/python-modules/bloodhound-py { };
 
   bloodyad = callPackage ../development/python-modules/bloodyad { };
