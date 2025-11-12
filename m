From: "Jeremy Fleischman" <jeremyfleischman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3.pkgs.iso639-lang: init at 2.6.3
Date: Wed, 12 Nov 2025 07:43:27 +0000
Message-ID: <460870.patch.e69f29555b72@nixpkgs.nixlore.dev>
In-Reply-To: <460870@nixpkgs.nixlore.dev>
References: <460870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460870/commits/e69f29555b721845e85a4e2a023d4a3e778be28b
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/iso639-lang/default.nix    | 42 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 44 insertions(+)
 create mode 100644 pkgs/development/python-modules/iso639-lang/default.nix

diff --git a/pkgs/development/python-modules/iso639-lang/default.nix b/pkgs/development/python-modules/iso639-lang/default.nix
new file mode 100644
index 000000000000..e43cb35597b4
--- /dev/null
+++ b/pkgs/development/python-modules/iso639-lang/default.nix
@@ -0,0 +1,42 @@
+{
+  buildPythonPackage,
+  fetchPypi,
+  lib,
+  setuptools,
+  pytestCheckHook,
+}:
+
+let
+  version = "2.6.3";
+in
+buildPythonPackage {
+  pname = "iso639-lang";
+  inherit version;
+  pyproject = true;
+
+  src = fetchPypi {
+    pname = "iso639_lang";
+    inherit version;
+    hash = "sha256-B43bfNAYLcwENnaRrMgCLd9xWLbLCfCPeYr4I/qGQmU=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [
+    "iso639"
+    "iso639.data"
+  ];
+
+  meta = {
+    description = "Fast, comprehensive, ISO 639 library";
+    homepage = "https://pypi.org/project/iso639-lang/";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ jfly ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 42841471400b..b429cd545821 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7360,6 +7360,8 @@ self: super: with self; {
 
   iso4217 = callPackage ../development/python-modules/iso4217 { };
 
+  iso639-lang = callPackage ../development/python-modules/iso639-lang { };
+
   iso8601 = callPackage ../development/python-modules/iso8601 { };
 
   isodate = callPackage ../development/python-modules/isodate { };
