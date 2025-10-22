From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/15] python3.pkgs.pymorphy2-dicts-ru: move expression to correct place
Date: Wed, 22 Oct 2025 08:56:52 +0000
Message-ID: <454488.patch.dcf5dd700418@nixpkgs.nixlore.dev>
In-Reply-To: <454488@nixpkgs.nixlore.dev>
References: <454488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454488/commits/dcf5dd70041883040fbe489365fdf35d09843b82
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pymorphy2-dicts-ru/default.nix            | 25 +++++++++++++++++++
 .../python-modules/pymorphy2/dicts-ru.nix     | 25 -------------------
 pkgs/top-level/python-packages.nix            |  2 +-
 3 files changed, 26 insertions(+), 26 deletions(-)
 create mode 100644 pkgs/development/python-modules/pymorphy2-dicts-ru/default.nix
 delete mode 100644 pkgs/development/python-modules/pymorphy2/dicts-ru.nix

diff --git a/pkgs/development/python-modules/pymorphy2-dicts-ru/default.nix b/pkgs/development/python-modules/pymorphy2-dicts-ru/default.nix
new file mode 100644
index 000000000000..2bab523c30c1
--- /dev/null
+++ b/pkgs/development/python-modules/pymorphy2-dicts-ru/default.nix
@@ -0,0 +1,25 @@
+{
+  lib,
+  fetchPypi,
+  buildPythonPackage,
+}:
+
+buildPythonPackage rec {
+  pname = "pymorphy2-dicts-ru";
+  version = "2.4.417127.4579844";
+  format = "setuptools";
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-eMrQOtymBQIavTh6Oy61FchRuG6UaCoe8jVKLHT8wZY=";
+  };
+
+  pythonImportsCheck = [ "pymorphy2_dicts_ru" ];
+
+  meta = with lib; {
+    description = "Russian dictionaries for pymorphy2";
+    homepage = "https://github.com/kmike/pymorphy2-dicts/";
+    license = licenses.mit;
+    maintainers = [ ];
+  };
+}
diff --git a/pkgs/development/python-modules/pymorphy2/dicts-ru.nix b/pkgs/development/python-modules/pymorphy2/dicts-ru.nix
deleted file mode 100644
index 2bab523c30c1..000000000000
--- a/pkgs/development/python-modules/pymorphy2/dicts-ru.nix
+++ /dev/null
@@ -1,25 +0,0 @@
-{
-  lib,
-  fetchPypi,
-  buildPythonPackage,
-}:
-
-buildPythonPackage rec {
-  pname = "pymorphy2-dicts-ru";
-  version = "2.4.417127.4579844";
-  format = "setuptools";
-
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-eMrQOtymBQIavTh6Oy61FchRuG6UaCoe8jVKLHT8wZY=";
-  };
-
-  pythonImportsCheck = [ "pymorphy2_dicts_ru" ];
-
-  meta = with lib; {
-    description = "Russian dictionaries for pymorphy2";
-    homepage = "https://github.com/kmike/pymorphy2-dicts/";
-    license = licenses.mit;
-    maintainers = [ ];
-  };
-}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9523371a1569..6ef06f66617d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13557,7 +13557,7 @@ self: super: with self; {
 
   pymorphy2 = callPackage ../development/python-modules/pymorphy2 { };
 
-  pymorphy2-dicts-ru = callPackage ../development/python-modules/pymorphy2/dicts-ru.nix { };
+  pymorphy2-dicts-ru = callPackage ../development/python-modules/pymorphy2-dicts-ru { };
 
   pymorphy3 = callPackage ../development/python-modules/pymorphy3 { };
 
