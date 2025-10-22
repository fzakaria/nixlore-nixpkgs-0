From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/15] python3.pkgs.pymorphy3-dicts-ru: move expression to correct place
Date: Wed, 22 Oct 2025 08:56:53 +0000
Message-ID: <454488.patch.1ddbadf1ea8b@nixpkgs.nixlore.dev>
In-Reply-To: <454488@nixpkgs.nixlore.dev>
References: <454488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454488/commits/1ddbadf1ea8b4134991b86de6fefb703c6c8a7ab
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pymorphy3-dicts-ru/default.nix            | 28 +++++++++++++++++++
 .../python-modules/pymorphy3/dicts-ru.nix     | 28 -------------------
 pkgs/top-level/python-packages.nix            |  2 +-
 3 files changed, 29 insertions(+), 29 deletions(-)
 create mode 100644 pkgs/development/python-modules/pymorphy3-dicts-ru/default.nix
 delete mode 100644 pkgs/development/python-modules/pymorphy3/dicts-ru.nix

diff --git a/pkgs/development/python-modules/pymorphy3-dicts-ru/default.nix b/pkgs/development/python-modules/pymorphy3-dicts-ru/default.nix
new file mode 100644
index 000000000000..83a91b0f6aae
--- /dev/null
+++ b/pkgs/development/python-modules/pymorphy3-dicts-ru/default.nix
@@ -0,0 +1,28 @@
+{
+  lib,
+  fetchPypi,
+  buildPythonPackage,
+}:
+
+buildPythonPackage rec {
+  pname = "pymorphy3-dicts-ru";
+  version = "2.4.417150.4580142";
+  format = "setuptools";
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-Oas3nUypBbr+1Q9a/Do95vlkNgV3b7yrxNMIjU7TgrA=";
+  };
+
+  # has no tests
+  doCheck = false;
+
+  pythonImportsCheck = [ "pymorphy3_dicts_ru" ];
+
+  meta = with lib; {
+    description = "Russian dictionaries for pymorphy3";
+    homepage = "https://github.com/no-plagiarism/pymorphy3-dicts";
+    license = licenses.mit;
+    maintainers = with maintainers; [ jboy ];
+  };
+}
diff --git a/pkgs/development/python-modules/pymorphy3/dicts-ru.nix b/pkgs/development/python-modules/pymorphy3/dicts-ru.nix
deleted file mode 100644
index 83a91b0f6aae..000000000000
--- a/pkgs/development/python-modules/pymorphy3/dicts-ru.nix
+++ /dev/null
@@ -1,28 +0,0 @@
-{
-  lib,
-  fetchPypi,
-  buildPythonPackage,
-}:
-
-buildPythonPackage rec {
-  pname = "pymorphy3-dicts-ru";
-  version = "2.4.417150.4580142";
-  format = "setuptools";
-
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-Oas3nUypBbr+1Q9a/Do95vlkNgV3b7yrxNMIjU7TgrA=";
-  };
-
-  # has no tests
-  doCheck = false;
-
-  pythonImportsCheck = [ "pymorphy3_dicts_ru" ];
-
-  meta = with lib; {
-    description = "Russian dictionaries for pymorphy3";
-    homepage = "https://github.com/no-plagiarism/pymorphy3-dicts";
-    license = licenses.mit;
-    maintainers = with maintainers; [ jboy ];
-  };
-}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 6ef06f66617d..135b5115fdd6 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13561,7 +13561,7 @@ self: super: with self; {
 
   pymorphy3 = callPackage ../development/python-modules/pymorphy3 { };
 
-  pymorphy3-dicts-ru = callPackage ../development/python-modules/pymorphy3/dicts-ru.nix { };
+  pymorphy3-dicts-ru = callPackage ../development/python-modules/pymorphy3-dicts-ru { };
 
   pymorphy3-dicts-uk = callPackage ../development/python-modules/pymorphy3/dicts-uk.nix { };
 
