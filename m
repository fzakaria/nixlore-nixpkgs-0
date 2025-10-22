From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/15] python3.pkgs.pymorphy3-dicts-uk: move expression to correct place
Date: Wed, 22 Oct 2025 08:56:54 +0000
Message-ID: <454488.patch.a9ff7f7ea69f@nixpkgs.nixlore.dev>
In-Reply-To: <454488@nixpkgs.nixlore.dev>
References: <454488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454488/commits/a9ff7f7ea69fc38e8f9ac57cdc190c33ca2a0a3e
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pymorphy3-dicts-uk/default.nix            | 28 +++++++++++++++++++
 .../python-modules/pymorphy3/dicts-uk.nix     | 28 -------------------
 pkgs/top-level/python-packages.nix            |  2 +-
 3 files changed, 29 insertions(+), 29 deletions(-)
 create mode 100644 pkgs/development/python-modules/pymorphy3-dicts-uk/default.nix
 delete mode 100644 pkgs/development/python-modules/pymorphy3/dicts-uk.nix

diff --git a/pkgs/development/python-modules/pymorphy3-dicts-uk/default.nix b/pkgs/development/python-modules/pymorphy3-dicts-uk/default.nix
new file mode 100644
index 000000000000..9a755f1559d7
--- /dev/null
+++ b/pkgs/development/python-modules/pymorphy3-dicts-uk/default.nix
@@ -0,0 +1,28 @@
+{
+  lib,
+  fetchPypi,
+  buildPythonPackage,
+}:
+
+buildPythonPackage rec {
+  pname = "pymorphy3-dicts-uk";
+  version = "2.4.1.1.1663094765";
+  format = "setuptools";
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-s5RaNBNuGTgGzeZXuicdiKYHYedRN8E9E4qNFCqNEqw=";
+  };
+
+  # has no tests
+  doCheck = false;
+
+  pythonImportsCheck = [ "pymorphy3_dicts_uk" ];
+
+  meta = with lib; {
+    description = "Ukrainian dictionaries for pymorphy3";
+    homepage = "https://github.com/no-plagiarism/pymorphy3-dicts";
+    license = licenses.mit;
+    maintainers = with maintainers; [ jboy ];
+  };
+}
diff --git a/pkgs/development/python-modules/pymorphy3/dicts-uk.nix b/pkgs/development/python-modules/pymorphy3/dicts-uk.nix
deleted file mode 100644
index 9a755f1559d7..000000000000
--- a/pkgs/development/python-modules/pymorphy3/dicts-uk.nix
+++ /dev/null
@@ -1,28 +0,0 @@
-{
-  lib,
-  fetchPypi,
-  buildPythonPackage,
-}:
-
-buildPythonPackage rec {
-  pname = "pymorphy3-dicts-uk";
-  version = "2.4.1.1.1663094765";
-  format = "setuptools";
-
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-s5RaNBNuGTgGzeZXuicdiKYHYedRN8E9E4qNFCqNEqw=";
-  };
-
-  # has no tests
-  doCheck = false;
-
-  pythonImportsCheck = [ "pymorphy3_dicts_uk" ];
-
-  meta = with lib; {
-    description = "Ukrainian dictionaries for pymorphy3";
-    homepage = "https://github.com/no-plagiarism/pymorphy3-dicts";
-    license = licenses.mit;
-    maintainers = with maintainers; [ jboy ];
-  };
-}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 135b5115fdd6..46dd121b4385 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13563,7 +13563,7 @@ self: super: with self; {
 
   pymorphy3-dicts-ru = callPackage ../development/python-modules/pymorphy3-dicts-ru { };
 
-  pymorphy3-dicts-uk = callPackage ../development/python-modules/pymorphy3/dicts-uk.nix { };
+  pymorphy3-dicts-uk = callPackage ../development/python-modules/pymorphy3-dicts-uk { };
 
   pympler = callPackage ../development/python-modules/pympler { };
 
