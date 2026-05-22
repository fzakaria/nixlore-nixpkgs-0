From: "Fede Barcelona" <fede_rico_94@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.hypothesis-graphql: init at 0.12.0
Date: Fri, 22 May 2026 08:40:22 +0000
Message-ID: <522955.patch.2c361d511982@nixpkgs.nixlore.dev>
In-Reply-To: <522955@nixpkgs.nixlore.dev>
References: <522955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522955/commits/2c361d5119823b10907a9a17ab7ff2ea61dc550c
X-GitHub-Login: tembleking
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../hypothesis-graphql/default.nix            | 51 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 53 insertions(+)
 create mode 100644 pkgs/development/python-modules/hypothesis-graphql/default.nix

diff --git a/pkgs/development/python-modules/hypothesis-graphql/default.nix b/pkgs/development/python-modules/hypothesis-graphql/default.nix
new file mode 100644
index 000000000000..99aa5a125daa
--- /dev/null
+++ b/pkgs/development/python-modules/hypothesis-graphql/default.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  graphql-core,
+  hatchling,
+  hypothesis,
+  pytest-xdist,
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "hypothesis-graphql";
+  version = "0.12.0";
+  pyproject = true;
+
+  src = fetchPypi {
+    pname = "hypothesis_graphql";
+    inherit (finalAttrs) version;
+    hash = "sha256-FfX2m24LmtiJ9Z00DgkdfUgUcTc+tqioWR0SaqVudwA=";
+  };
+
+  build-system = [ hatchling ];
+
+  dependencies = [
+    graphql-core
+    hypothesis
+  ];
+
+  nativeCheckInputs = [
+    pytest-xdist
+    pytestCheckHook
+  ];
+
+  enabledTestPaths = [ "test/" ];
+
+  disabledTestPaths = [
+    # Corpus-based property tests over ~100 schemas are very slow
+    "test/test_corpus.py"
+  ];
+
+  pythonImportsCheck = [ "hypothesis_graphql" ];
+
+  meta = {
+    description = "Hypothesis strategies for GraphQL queries";
+    homepage = "https://github.com/Stranger6667/hypothesis-graphql";
+    changelog = "https://github.com/Stranger6667/hypothesis-graphql/blob/v${finalAttrs.version}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ tembleking ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 73ea6e0ad256..bedc6f64aee5 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7399,6 +7399,8 @@ self: super: with self; {
 
   hypothesis-auto = callPackage ../development/python-modules/hypothesis-auto { };
 
+  hypothesis-graphql = callPackage ../development/python-modules/hypothesis-graphql { };
+
   hypothesis_6_136 = callPackage ../development/python-modules/hypothesis/hypothesis_6_136.nix { };
 
   hypothesmith = callPackage ../development/python-modules/hypothesmith { };
