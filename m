From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 003/100] python3Packages.ancpbids: rename from ancp-bids
Date: Wed, 17 Jun 2026 20:51:20 +0000
Message-ID: <532778.patch.b72cbb85d8e6@nixpkgs.nixlore.dev>
In-Reply-To: <532778@nixpkgs.nixlore.dev>
References: <532778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532778/commits/b72cbb85d8e6db4a033a25fe3a082d3b543c4c81
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The project name (e.g. on PyPI) is ancpbids.
---
 .../python-modules/ancp-bids/default.nix      | 45 -------------------
 .../python-modules/ancpbids/default.nix       | 45 +++++++++++++++++++
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 +-
 4 files changed, 47 insertions(+), 46 deletions(-)
 delete mode 100644 pkgs/development/python-modules/ancp-bids/default.nix
 create mode 100644 pkgs/development/python-modules/ancpbids/default.nix

diff --git a/pkgs/development/python-modules/ancp-bids/default.nix b/pkgs/development/python-modules/ancp-bids/default.nix
deleted file mode 100644
index 1e0b8e9158c1..000000000000
--- a/pkgs/development/python-modules/ancp-bids/default.nix
+++ /dev/null
@@ -1,45 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  pytestCheckHook,
-  setuptools,
-  numpy,
-  pandas,
-}:
-
-buildPythonPackage rec {
-  pname = "ancp-bids";
-  version = "0.3.1";
-  pyproject = true;
-
-  # `tests/data` dir missing from PyPI dist
-  src = fetchFromGitHub {
-    owner = "ANCPLabOldenburg";
-    repo = "ancp-bids";
-    tag = version;
-    hash = "sha256-brkhXz2b1nR/tjkZQZY5S+P0+GbESvJsANQcVWRCa9k=";
-  };
-
-  build-system = [ setuptools ];
-
-  nativeCheckInputs = [
-    numpy
-    pandas
-    pytestCheckHook
-  ];
-
-  pythonImportsCheck = [ "ancpbids" ];
-
-  enabledTestPaths = [ "tests/auto" ];
-
-  disabledTests = [ "test_fetch_dataset" ];
-
-  meta = {
-    homepage = "https://ancpbids.readthedocs.io";
-    description = "Read/write/validate/query BIDS datasets";
-    changelog = "https://github.com/ANCPLabOldenburg/ancp-bids/releases/tag/${src.tag}";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ bcdarwin ];
-  };
-}
diff --git a/pkgs/development/python-modules/ancpbids/default.nix b/pkgs/development/python-modules/ancpbids/default.nix
new file mode 100644
index 000000000000..fa240945d297
--- /dev/null
+++ b/pkgs/development/python-modules/ancpbids/default.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pytestCheckHook,
+  setuptools,
+  numpy,
+  pandas,
+}:
+
+buildPythonPackage rec {
+  pname = "ancpbids";
+  version = "0.3.1";
+  pyproject = true;
+
+  # `tests/data` dir missing from PyPI dist
+  src = fetchFromGitHub {
+    owner = "ANCPLabOldenburg";
+    repo = "ancp-bids";
+    tag = version;
+    hash = "sha256-brkhXz2b1nR/tjkZQZY5S+P0+GbESvJsANQcVWRCa9k=";
+  };
+
+  build-system = [ setuptools ];
+
+  nativeCheckInputs = [
+    numpy
+    pandas
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [ "ancpbids" ];
+
+  enabledTestPaths = [ "tests/auto" ];
+
+  disabledTests = [ "test_fetch_dataset" ];
+
+  meta = {
+    homepage = "https://ancpbids.readthedocs.io";
+    description = "Read/write/validate/query BIDS datasets";
+    changelog = "https://github.com/ANCPLabOldenburg/ancp-bids/releases/tag/${src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ bcdarwin ];
+  };
+}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 16df0610345a..a6b6947956b4 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -86,6 +86,7 @@ mapAliases {
   amazon-kclpy = throw "amazon-kclpy has been removed because it has been marked as broken since at least November 2024."; # Added 2025-10-03
   amazon_kclpy = throw "'amazon_kclpy' has been renamed to/replaced by 'amazon-kclpy'"; # Converted to throw 2025-10-29
   amqplib = throw "amqplib has been removed as it was unmaintained upstream"; # Added 2025-11-22
+  ancp-bids = ancpbids; # added 2026-06-18
   ansiconv = throw "ansiconv has been removed because it was archived upstream"; # Added 2026-01-14
   ansiwrap = throw "ansiwrap has been removed because it has been marked as broken since at least November 2024."; # Added 2025-10-03
   apkit = throw "apkit was removed because it is unmaintained upstream and different from apkit on PyPI"; # added 2025-09-13
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 86476eafd4fd..69d74691c137 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1069,7 +1069,7 @@ self: super: with self; {
 
   anchor-kr = callPackage ../development/python-modules/anchor-kr { };
 
-  ancp-bids = callPackage ../development/python-modules/ancp-bids { };
+  ancpbids = callPackage ../development/python-modules/ancpbids { };
 
   androguard = callPackage ../development/python-modules/androguard { };
 
