From: "Fede Barcelona" <fede_rico_94@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.hypothesis-jsonschema: init at 0.23.1
Date: Fri, 22 May 2026 08:36:52 +0000
Message-ID: <522951.patch.d235523afc0a@nixpkgs.nixlore.dev>
In-Reply-To: <522951@nixpkgs.nixlore.dev>
References: <522951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522951/commits/d235523afc0af37ad27b26e6a193819a956b26f9
X-GitHub-Login: tembleking
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../hypothesis-jsonschema/default.nix         | 40 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 42 insertions(+)
 create mode 100644 pkgs/development/python-modules/hypothesis-jsonschema/default.nix

diff --git a/pkgs/development/python-modules/hypothesis-jsonschema/default.nix b/pkgs/development/python-modules/hypothesis-jsonschema/default.nix
new file mode 100644
index 000000000000..08e2dd96063b
--- /dev/null
+++ b/pkgs/development/python-modules/hypothesis-jsonschema/default.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  hypothesis,
+  jsonschema,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "hypothesis-jsonschema";
+  version = "0.23.1";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-9KwDICQ0KkFJoQJTmE9aVza4Kz/ir7CIjzg0oxFT8hU=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    hypothesis
+    jsonschema
+  ];
+
+  # Tests require a `gen_schemas` helper module and a JSON Schema corpus that
+  # are not shipped in the PyPI sdist.
+  doCheck = false;
+
+  pythonImportsCheck = [ "hypothesis_jsonschema" ];
+
+  meta = {
+    description = "Hypothesis strategies for JSON-Schema-based property testing";
+    homepage = "https://github.com/python-jsonschema/hypothesis-jsonschema";
+    changelog = "https://github.com/python-jsonschema/hypothesis-jsonschema/blob/master/CHANGELOG.md";
+    license = lib.licenses.mpl20;
+    maintainers = with lib.maintainers; [ tembleking ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 73ea6e0ad256..c5e26fdd3078 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7399,6 +7399,8 @@ self: super: with self; {
 
   hypothesis-auto = callPackage ../development/python-modules/hypothesis-auto { };
 
+  hypothesis-jsonschema = callPackage ../development/python-modules/hypothesis-jsonschema { };
+
   hypothesis_6_136 = callPackage ../development/python-modules/hypothesis/hypothesis_6_136.nix { };
 
   hypothesmith = callPackage ../development/python-modules/hypothesmith { };
