From: "Daniel Fahey" <daniel.fahey@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] python3Packages.dedupe-levenshtein-search: init at 1.4.5
Date: Mon, 20 Oct 2025 09:02:59 +0000
Message-ID: <453792.patch.d3edbad75fba@nixpkgs.nixlore.dev>
In-Reply-To: <453792@nixpkgs.nixlore.dev>
References: <453792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453792/commits/d3edbad75fba40eb8e7dadc375ddcb8343de29c9
X-GitHub-Login: daniel-fahey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../dedupe-levenshtein-search/default.nix     | 45 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 47 insertions(+)
 create mode 100644 pkgs/development/python-modules/dedupe-levenshtein-search/default.nix

diff --git a/pkgs/development/python-modules/dedupe-levenshtein-search/default.nix b/pkgs/development/python-modules/dedupe-levenshtein-search/default.nix
new file mode 100644
index 000000000000..40527a894cd4
--- /dev/null
+++ b/pkgs/development/python-modules/dedupe-levenshtein-search/default.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  setuptools,
+
+  # tests
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "dedupe-levenshtein-search";
+  version = "1.4.5";
+  pyproject = true;
+
+  # NOTE: This is a fork of mattandahalfew/Levenshtein_search created for MIT licensing.
+  # TODO: Evaluate if upstream version could be used instead.
+  src = fetchFromGitHub {
+    owner = "dedupeio";
+    repo = "Levenshtein_search";
+    tag = "v${version}";
+    hash = "sha256-YhsZA28H4OUkQEBtJ+9OXJld4Z/PJbOPqAQQ9qaXSjk=";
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
+    "Levenshtein_search"
+  ];
+
+  meta = {
+    description = "Search through documents for approximately matching strings using Levenshtein distance";
+    homepage = "https://github.com/dedupeio/Levenshtein_search";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ daniel-fahey ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 8f81677a7725..5c331334d060 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3536,6 +3536,8 @@ self: super: with self; {
 
   decorator = callPackage ../development/python-modules/decorator { };
 
+  dedupe-levenshtein-search = callPackage ../development/python-modules/dedupe-levenshtein-search { };
+
   deebot-client = callPackage ../development/python-modules/deebot-client { };
 
   deemix = callPackage ../development/python-modules/deemix { };
