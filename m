From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.bloodhound: rename from bloodhound-py
Date: Tue, 04 Aug 2026 19:30:52 +0000
Message-ID: <549267.patch.f638c15b892d@nixpkgs.nixlore.dev>
In-Reply-To: <549267@nixpkgs.nixlore.dev>
References: <549267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549267/commits/f638c15b892d97180efc523a85917aaed4e67892
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The project name (e.g. on PyPI) is bloodhound.
---
 pkgs/by-name/ne/netexec/package.nix           |  4 +-
 .../python-modules/bloodhound-py/default.nix  | 44 -------------------
 .../python-modules/bloodhound/default.nix     | 43 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +-
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 +-
 6 files changed, 48 insertions(+), 48 deletions(-)
 delete mode 100644 pkgs/development/python-modules/bloodhound-py/default.nix
 create mode 100644 pkgs/development/python-modules/bloodhound/default.nix

diff --git a/pkgs/by-name/ne/netexec/package.nix b/pkgs/by-name/ne/netexec/package.nix
index b3974dc5fe7b..d536b99f6613 100644
--- a/pkgs/by-name/ne/netexec/package.nix
+++ b/pkgs/by-name/ne/netexec/package.nix
@@ -43,7 +43,7 @@ python.pkgs.buildPythonApplication (finalAttrs: {
   pythonRemoveDeps = [
     # Fail to detect dev version requirement
     "neo4j"
-    # No python package in nixpkgs; use bloodhound-py instead.
+    # No python package in nixpkgs; use bloodhound instead.
     "bloodhound-ce"
   ];
 
@@ -72,7 +72,7 @@ python.pkgs.buildPythonApplication (finalAttrs: {
     argcomplete
     asyauth
     beautifulsoup4
-    bloodhound-py
+    bloodhound
     certipy-ad
     dploot
     dsinternals
diff --git a/pkgs/development/python-modules/bloodhound-py/default.nix b/pkgs/development/python-modules/bloodhound-py/default.nix
deleted file mode 100644
index 0c8229063462..000000000000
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
-buildPythonPackage (finalAttrs: {
-  pname = "bloodhound-py";
-  version = "1.9.0";
-  pyproject = true;
-
-  src = fetchPypi {
-    inherit (finalAttrs) version;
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
-})
diff --git a/pkgs/development/python-modules/bloodhound/default.nix b/pkgs/development/python-modules/bloodhound/default.nix
new file mode 100644
index 000000000000..144d8fb85e08
--- /dev/null
+++ b/pkgs/development/python-modules/bloodhound/default.nix
@@ -0,0 +1,43 @@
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
+buildPythonPackage (finalAttrs: {
+  pname = "bloodhound";
+  version = "1.9.0";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit (finalAttrs) pname version;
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
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ff5c2b2eed29..4832cd525322 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -289,7 +289,7 @@ with pkgs;
 
   cve = with python3Packages; toPythonApplication cvelib;
 
-  bloodhound-py = with python3Packages; toPythonApplication bloodhound-py;
+  bloodhound-py = with python3Packages; toPythonApplication bloodhound;
 
   # Zip file format only allows times after year 1980, which makes e.g. Python
   # wheel building fail with:
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 579b8ab11d6c..0968501b8729 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -139,6 +139,7 @@ mapAliases {
   bkcharts = throw "'bkcharts' has been removed as the upstream repository was archived in 2018"; # added 2025-08-26
   BlinkStick = throw "'BlinkStick' has been renamed to/replaced by 'blinkstick'"; # Converted to throw 2025-10-29
   blockchain = throw "'blockchain' has been removed because its source is unavailable"; # added 2026-07-20
+  bloodhound-py = bloodhound; # added 2026-08-04
   boiboite-opener-framework = throw "'boiboite-opener-framework' has been removed as it was unmaintained upstream"; # Added 2026-03-23
   bsblan = throw "'bsblan' has been renamed to/replaced by 'python-bsblan'"; # Converted to throw 2025-10-29
   bsddb3 = throw "'bsddb3' has been removed because it was deprecated in favor of 'berkeleydb'"; # added 2026-01-20
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 8a7f5b9c103d..93038e427cf0 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2509,7 +2509,7 @@ self: super: with self; {
 
   blocksat-cli = callPackage ../development/python-modules/blocksat-cli { };
 
-  bloodhound-py = callPackage ../development/python-modules/bloodhound-py { };
+  bloodhound = callPackage ../development/python-modules/bloodhound { };
 
   bloodyad = callPackage ../development/python-modules/bloodyad { };
 
