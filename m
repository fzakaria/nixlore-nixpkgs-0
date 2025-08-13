From: "Andrew Pan" <a@tny.town>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] ocp-gordon: init at 0.1.18
Date: Wed, 13 Aug 2025 00:57:32 +0000
Message-ID: <433247.patch.6e8982296360@nixpkgs.nixlore.dev>
In-Reply-To: <433247@nixpkgs.nixlore.dev>
References: <433247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433247/commits/6e8982296360cd500ca1207cd65138129c29c42a
X-GitHub-Login: tnytown
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/ocp-gordon/default.nix     | 39 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 41 insertions(+)
 create mode 100644 pkgs/development/python-modules/ocp-gordon/default.nix

diff --git a/pkgs/development/python-modules/ocp-gordon/default.nix b/pkgs/development/python-modules/ocp-gordon/default.nix
new file mode 100644
index 000000000000..69ec61cb64be
--- /dev/null
+++ b/pkgs/development/python-modules/ocp-gordon/default.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  pytestCheckHook,
+  setuptools-scm,
+  cadquery-ocp,
+  numpy,
+  scipy,
+}:
+buildPythonPackage rec {
+  pname = "ocp_gordon";
+  version = "0.1.18";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-6n90FNMfkQp5Vw+SGP4AHPrH36ILNHmUBqQgxnne5rs=";
+  };
+
+  build-system = [ setuptools-scm ];
+
+  dependencies = [
+    cadquery-ocp
+    numpy
+    scipy
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  meta = {
+    description = "A Python library for Gordon Surface interpolation using B-splines";
+    homepage = "https://pypi.org/project/ocp-gordon/";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ tnytown ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 54547b1ab16a..dd87d4932814 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11181,6 +11181,8 @@ self: super: with self; {
 
   ocifs = callPackage ../development/python-modules/ocifs { };
 
+  ocp-gordon = callPackage ../development/python-modules/ocp-gordon { };
+
   ocpsvg = callPackage ../development/python-modules/ocpsvg { };
 
   ocrmypdf = callPackage ../development/python-modules/ocrmypdf { tesseract = pkgs.tesseract5; };
