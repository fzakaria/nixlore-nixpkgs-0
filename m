From: "provokateurin" <kate@provokateurin.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] python3Packages.dict2css: init at 0.3.0.post1
Date: Fri, 21 Nov 2025 18:06:01 +0000
Message-ID: <463822.patch.ddc81a564b2c@nixpkgs.nixlore.dev>
In-Reply-To: <463822@nixpkgs.nixlore.dev>
References: <463822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463822/commits/ddc81a564b2c3e7e0c4b917c3944ad909187a2e6
X-GitHub-Login: provokateurin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/dict2css/default.nix       | 31 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 33 insertions(+)
 create mode 100644 pkgs/development/python-modules/dict2css/default.nix

diff --git a/pkgs/development/python-modules/dict2css/default.nix b/pkgs/development/python-modules/dict2css/default.nix
new file mode 100644
index 000000000000..17689e20acf0
--- /dev/null
+++ b/pkgs/development/python-modules/dict2css/default.nix
@@ -0,0 +1,31 @@
+{
+  buildPythonPackage,
+  fetchPypi,
+  whey,
+  cssutils,
+  lib,
+}:
+buildPythonPackage rec {
+  pname = "dict2css";
+  version = "0.3.0.post1";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit version;
+    pname = "dict2css";
+    hash = "sha256-icVEwhxMp0csP/+50309km9gYymv23Udwd5npBG3Bxk=";
+  };
+
+  build-system = [ whey ];
+
+  dependencies = [ cssutils ];
+
+  pythonImportsCheck = [ "dict2css" ];
+
+  meta = {
+    description = "μ-library for constructing cascading style sheets from Python dictionaries";
+    homepage = "https://github.com/sphinx-toolbox/dict2css";
+    license = lib.licenses.mit;
+    maintainers = [ ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c236dae77d52..a669a90bdc26 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3745,6 +3745,8 @@ self: super: with self; {
 
   dicomweb-client = callPackage ../development/python-modules/dicomweb-client { };
 
+  dict2css = callPackage ../development/python-modules/dict2css { };
+
   dict2xml = callPackage ../development/python-modules/dict2xml { };
 
   dictdiffer = callPackage ../development/python-modules/dictdiffer { };
