From: "HHR2020" <76608828+HHR2020@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.pdfservices-sdk: init at 4.2.0
Date: Tue, 02 Dec 2025 14:45:58 +0000
Message-ID: <467150.patch.324a174ea2dc@nixpkgs.nixlore.dev>
In-Reply-To: <467150@nixpkgs.nixlore.dev>
References: <467150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467150/commits/324a174ea2dcd1a650519b69ba1af5161df51d21
X-GitHub-Login: HHR2020
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: dotlambda <github@dotlambda.de>
---
 .../pdfservices-sdk/default.nix               | 48 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 50 insertions(+)
 create mode 100644 pkgs/development/python-modules/pdfservices-sdk/default.nix

diff --git a/pkgs/development/python-modules/pdfservices-sdk/default.nix b/pkgs/development/python-modules/pdfservices-sdk/default.nix
new file mode 100644
index 000000000000..243899696ff5
--- /dev/null
+++ b/pkgs/development/python-modules/pdfservices-sdk/default.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  defusedxml,
+  requests,
+  sphinx,
+  sphinx-rtd-theme,
+}:
+
+buildPythonPackage rec {
+  pname = "pdfservices-sdk";
+  version = "4.2.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "adobe";
+    repo = "pdfservices-python-sdk";
+    tag = "v${version}";
+    hash = "sha256-m2k+IS+M8UrdrpLnk2OwRolAVq73StMY1WnxzOujBIM=";
+  };
+
+  pythonRelaxDeps = true;
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    defusedxml
+    requests
+    sphinx
+    sphinx-rtd-theme
+  ];
+
+  pythonImportsCheck = [
+    "adobe.pdfservices"
+  ];
+
+  meta = {
+    description = "Adobe PDFServices Python SDK";
+    homepage = "https://github.com/adobe/pdfservices-python-sdk";
+    license = lib.licenses.unfree;
+    maintainers = with lib.maintainers; [ hhr2020 ];
+    sourceProvenance = with lib.sourceTypes; [ fromSource ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index df470be506f1..d7f52ab5f907 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12018,6 +12018,8 @@ self: super: with self; {
 
   pdfrw2 = callPackage ../development/python-modules/pdfrw2 { };
 
+  pdfservices-sdk = callPackage ../development/python-modules/pdfservices-sdk { };
+
   pdftotext = callPackage ../development/python-modules/pdftotext { };
 
   pdm-backend = callPackage ../development/python-modules/pdm-backend { };
