From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/28] python3Packages.cvelib: migrate to by-name
Date: Fri, 23 Jan 2026 01:28:44 +0000
Message-ID: <482889.patch.ba9e42bbd872@nixpkgs.nixlore.dev>
In-Reply-To: <482889@nixpkgs.nixlore.dev>
References: <482889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482889/commits/ba9e42bbd872c2a4c68bcb17e0e816ff45e758da
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cv/cve/package.nix               |  5 ++
 pkgs/by-name/cv/cve/unwrapped.nix             | 48 +++++++++++++++++++
 .../python-modules/cvelib/default.nix         | 48 -------------------
 pkgs/top-level/all-packages.nix               |  1 -
 pkgs/top-level/python-packages.nix            |  2 +-
 5 files changed, 54 insertions(+), 50 deletions(-)
 create mode 100644 pkgs/by-name/cv/cve/package.nix
 create mode 100644 pkgs/by-name/cv/cve/unwrapped.nix
 delete mode 100644 pkgs/development/python-modules/cvelib/default.nix

diff --git a/pkgs/by-name/cv/cve/package.nix b/pkgs/by-name/cv/cve/package.nix
new file mode 100644
index 000000000000..f09a850894d3
--- /dev/null
+++ b/pkgs/by-name/cv/cve/package.nix
@@ -0,0 +1,5 @@
+{
+  python3Packages,
+}:
+
+python3Packages.toPythonApplication python3Packages.cvelib
diff --git a/pkgs/by-name/cv/cve/unwrapped.nix b/pkgs/by-name/cv/cve/unwrapped.nix
new file mode 100644
index 000000000000..7aea8a6a4919
--- /dev/null
+++ b/pkgs/by-name/cv/cve/unwrapped.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  buildPythonPackage,
+  click,
+  cve,
+  fetchFromGitHub,
+  jsonschema,
+  pytestCheckHook,
+  requests,
+  hatchling,
+  testers,
+}:
+
+buildPythonPackage rec {
+  pname = "cvelib";
+  version = "1.8.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "RedHatProductSecurity";
+    repo = "cvelib";
+    tag = version;
+    hash = "sha256-lbwrZSzJaP+nKFwt7xiq/LTzgOuf8aELxjrxEKkYpfc=";
+  };
+
+  build-system = [ hatchling ];
+
+  dependencies = [
+    click
+    jsonschema
+    requests
+  ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  pythonImportsCheck = [ "cvelib" ];
+
+  passthru.tests.version = testers.testVersion { package = cve; };
+
+  meta = {
+    description = "Library and a command line interface for the CVE Services API";
+    homepage = "https://github.com/RedHatProductSecurity/cvelib";
+    changelog = "https://github.com/RedHatProductSecurity/cvelib/blob/${src.tag}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ raboof ];
+    mainProgram = "cve";
+  };
+}
diff --git a/pkgs/development/python-modules/cvelib/default.nix b/pkgs/development/python-modules/cvelib/default.nix
deleted file mode 100644
index 7aea8a6a4919..000000000000
--- a/pkgs/development/python-modules/cvelib/default.nix
+++ /dev/null
@@ -1,48 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  click,
-  cve,
-  fetchFromGitHub,
-  jsonschema,
-  pytestCheckHook,
-  requests,
-  hatchling,
-  testers,
-}:
-
-buildPythonPackage rec {
-  pname = "cvelib";
-  version = "1.8.0";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "RedHatProductSecurity";
-    repo = "cvelib";
-    tag = version;
-    hash = "sha256-lbwrZSzJaP+nKFwt7xiq/LTzgOuf8aELxjrxEKkYpfc=";
-  };
-
-  build-system = [ hatchling ];
-
-  dependencies = [
-    click
-    jsonschema
-    requests
-  ];
-
-  nativeCheckInputs = [ pytestCheckHook ];
-
-  pythonImportsCheck = [ "cvelib" ];
-
-  passthru.tests.version = testers.testVersion { package = cve; };
-
-  meta = {
-    description = "Library and a command line interface for the CVE Services API";
-    homepage = "https://github.com/RedHatProductSecurity/cvelib";
-    changelog = "https://github.com/RedHatProductSecurity/cvelib/blob/${src.tag}/CHANGELOG.md";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ raboof ];
-    mainProgram = "cve";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index fe967146ddb1..80b61ec1eda9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -273,7 +273,6 @@ with pkgs;
 
   # addDriverRunpath is the preferred package name, as this enables
   # many more scenarios than just opengl now.
-  cve = with python3Packages; toPythonApplication cvelib;
 
   # Zip file format only allows times after year 1980, which makes e.g. Python
   # wheel building fail with:
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e2d38a572d19..862d18a1b9b0 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3434,7 +3434,7 @@ self: super: with self; {
 
   cv2-enumerate-cameras = callPackage ../development/python-modules/cv2-enumerate-cameras { };
 
-  cvelib = callPackage ../development/python-modules/cvelib { };
+  cvelib = callPackage ../by-name/cv/cve/unwrapped.nix { };
 
   cvss = callPackage ../development/python-modules/cvss { };
 
