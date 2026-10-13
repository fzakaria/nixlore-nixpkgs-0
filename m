From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.duct: rename from duct-py
Date: Tue, 13 Oct 2026 22:30:00 +0000
Message-ID: <573805.patch.d5549fdc163d@nixpkgs.nixlore.dev>
In-Reply-To: <573805@nixpkgs.nixlore.dev>
References: <573805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573805/commits/d5549fdc163db5e9ef6478dbe22872920a6f58e1
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The PyPI distribution is called "duct", so pythonMetadataCheckPhase
could not find metadata for "duct-py". Rename the attribute to match
and keep an alias.

Assisted-by: claude-opus-5-5
---
 .../python-modules/duct-py/default.nix        | 44 -------------------
 .../python-modules/duct/default.nix           | 44 +++++++++++++++++++
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 +-
 4 files changed, 46 insertions(+), 45 deletions(-)
 delete mode 100644 pkgs/development/python-modules/duct-py/default.nix
 create mode 100644 pkgs/development/python-modules/duct/default.nix

diff --git a/pkgs/development/python-modules/duct-py/default.nix b/pkgs/development/python-modules/duct-py/default.nix
deleted file mode 100644
index 3bb63cd26ae9..000000000000
--- a/pkgs/development/python-modules/duct-py/default.nix
+++ /dev/null
@@ -1,44 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  hatchling,
-  pytestCheckHook,
-  ps,
-}:
-
-buildPythonPackage rec {
-  pname = "duct-py";
-  version = "1.0.1";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "oconnor663";
-    repo = "duct.py";
-    tag = version;
-    hash = "sha256-i811nQB8CVJPYPR0Jdzpk64EXxrTMDIBpdDoUs9Xu/k=";
-  };
-
-  build-system = [ hatchling ];
-
-  pythonImportsCheck = [ "duct" ];
-
-  nativeCheckInputs = [
-    pytestCheckHook
-    ps
-  ];
-
-  disabledTests = [
-    # This test completely empties the environment then tries to run a Python command.
-    # The test then fails because it can't find the `python` executable. It's unclear
-    # how this test even passes _outside_ of Nix.
-    "test_full_env"
-  ];
-
-  meta = {
-    description = "Python library for running child processes";
-    homepage = "https://github.com/oconnor663/duct.py";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ zmitchell ];
-  };
-}
diff --git a/pkgs/development/python-modules/duct/default.nix b/pkgs/development/python-modules/duct/default.nix
new file mode 100644
index 000000000000..a42b8d71864c
--- /dev/null
+++ b/pkgs/development/python-modules/duct/default.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  hatchling,
+  pytestCheckHook,
+  ps,
+}:
+
+buildPythonPackage rec {
+  pname = "duct";
+  version = "1.0.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "oconnor663";
+    repo = "duct.py";
+    tag = version;
+    hash = "sha256-i811nQB8CVJPYPR0Jdzpk64EXxrTMDIBpdDoUs9Xu/k=";
+  };
+
+  build-system = [ hatchling ];
+
+  pythonImportsCheck = [ "duct" ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    ps
+  ];
+
+  disabledTests = [
+    # This test completely empties the environment then tries to run a Python command.
+    # The test then fails because it can't find the `python` executable. It's unclear
+    # how this test even passes _outside_ of Nix.
+    "test_full_env"
+  ];
+
+  meta = {
+    description = "Python library for running child processes";
+    homepage = "https://github.com/oconnor663/duct.py";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ zmitchell ];
+  };
+}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index a9ecc5c495e1..a3006d23d3f4 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -234,6 +234,7 @@ mapAliases {
   docker_pycreds = throw "'docker_pycreds' has been renamed to/replaced by 'docker-pycreds'"; # Converted to throw 2025-10-29
   dogpile_cache = throw "'dogpile_cache' has been renamed to/replaced by 'dogpile-cache'"; # Converted to throw 2025-10-29
   duckduckgo-search = throw "duckduckgo-search was renamed to ddgs, use ddgs instead"; # added 2025-10-20
+  duct-py = duct; # added 2026-10-13
   dukpy = throw "'dukpy' was removed as the only consumer pyload-ng was removed"; # added 2026-03-21
   dynd = throw "'dynd' has been removed due to lack of maintenance"; # added 2026-03-24
   easyeda2ato = throw "easyeda2ato as been removed in favor of atopile-easyda2kicad"; # added 2025-06-08
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9e9c35b89734..fcd82bfeb104 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5310,7 +5310,7 @@ self: super: with self; {
 
   duckdb-engine = callPackage ../development/python-modules/duckdb-engine { };
 
-  duct-py = callPackage ../development/python-modules/duct-py { };
+  duct = callPackage ../development/python-modules/duct { };
 
   duden = callPackage ../development/python-modules/duden { };
 
