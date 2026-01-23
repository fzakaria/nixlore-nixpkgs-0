From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/28] python3Packages.oletools: migrate to by-name
Date: Fri, 23 Jan 2026 01:28:55 +0000
Message-ID: <482889.patch.2dbb3e834d0f@nixpkgs.nixlore.dev>
In-Reply-To: <482889@nixpkgs.nixlore.dev>
References: <482889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482889/commits/2dbb3e834d0fab6a95a7d1747c4e08c9d35b4487
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ol/oletools/package.nix          |  5 ++
 pkgs/by-name/ol/oletools/unwrapped.nix        | 59 +++++++++++++++++++
 .../python-modules/oletools/default.nix       | 59 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 pkgs/top-level/python-packages.nix            |  2 +-
 5 files changed, 65 insertions(+), 62 deletions(-)
 create mode 100644 pkgs/by-name/ol/oletools/package.nix
 create mode 100644 pkgs/by-name/ol/oletools/unwrapped.nix
 delete mode 100644 pkgs/development/python-modules/oletools/default.nix

diff --git a/pkgs/by-name/ol/oletools/package.nix b/pkgs/by-name/ol/oletools/package.nix
new file mode 100644
index 000000000000..73e0401541fa
--- /dev/null
+++ b/pkgs/by-name/ol/oletools/package.nix
@@ -0,0 +1,5 @@
+{
+  python3Packages,
+}:
+
+python3Packages.toPythonApplication python3Packages.oletools
diff --git a/pkgs/by-name/ol/oletools/unwrapped.nix b/pkgs/by-name/ol/oletools/unwrapped.nix
new file mode 100644
index 000000000000..2ccd85b43e80
--- /dev/null
+++ b/pkgs/by-name/ol/oletools/unwrapped.nix
@@ -0,0 +1,59 @@
+{
+  lib,
+  buildPythonPackage,
+  colorclass,
+  easygui,
+  fetchFromGitHub,
+  msoffcrypto-tool,
+  olefile,
+  pcodedmp,
+  pyparsing,
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "oletools";
+  version = "0.60.2";
+  format = "setuptools";
+
+  src = fetchFromGitHub {
+    owner = "decalage2";
+    repo = "oletools";
+    rev = "v${version}";
+    hash = "sha256-ons1VeWStxUZw2CPpnX9p5I3Q7cMhi34JU8TeuUDt+Y=";
+  };
+
+  propagatedBuildInputs = [
+    colorclass
+    easygui
+    msoffcrypto-tool
+    olefile
+    pcodedmp
+    pyparsing
+  ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  postPatch = ''
+    substituteInPlace setup.py \
+      --replace "pyparsing>=2.1.0,<3" "pyparsing>=2.1.0"
+  '';
+
+  disabledTests = [
+    # Test fails with AssertionError: Tuples differ: ('MS Word 2007+...
+    "test_all"
+    "test_xlm"
+  ];
+
+  pythonImportsCheck = [ "oletools" ];
+
+  meta = {
+    description = "Module to analyze MS OLE2 files and MS Office documents";
+    homepage = "https://github.com/decalage2/oletools";
+    license = with lib.licenses; [
+      bsd2 # and
+      mit
+    ];
+    maintainers = with lib.maintainers; [ fab ];
+  };
+}
diff --git a/pkgs/development/python-modules/oletools/default.nix b/pkgs/development/python-modules/oletools/default.nix
deleted file mode 100644
index 2ccd85b43e80..000000000000
--- a/pkgs/development/python-modules/oletools/default.nix
+++ /dev/null
@@ -1,59 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  colorclass,
-  easygui,
-  fetchFromGitHub,
-  msoffcrypto-tool,
-  olefile,
-  pcodedmp,
-  pyparsing,
-  pytestCheckHook,
-}:
-
-buildPythonPackage rec {
-  pname = "oletools";
-  version = "0.60.2";
-  format = "setuptools";
-
-  src = fetchFromGitHub {
-    owner = "decalage2";
-    repo = "oletools";
-    rev = "v${version}";
-    hash = "sha256-ons1VeWStxUZw2CPpnX9p5I3Q7cMhi34JU8TeuUDt+Y=";
-  };
-
-  propagatedBuildInputs = [
-    colorclass
-    easygui
-    msoffcrypto-tool
-    olefile
-    pcodedmp
-    pyparsing
-  ];
-
-  nativeCheckInputs = [ pytestCheckHook ];
-
-  postPatch = ''
-    substituteInPlace setup.py \
-      --replace "pyparsing>=2.1.0,<3" "pyparsing>=2.1.0"
-  '';
-
-  disabledTests = [
-    # Test fails with AssertionError: Tuples differ: ('MS Word 2007+...
-    "test_all"
-    "test_xlm"
-  ];
-
-  pythonImportsCheck = [ "oletools" ];
-
-  meta = {
-    description = "Module to analyze MS OLE2 files and MS Office documents";
-    homepage = "https://github.com/decalage2/oletools";
-    license = with lib.licenses; [
-      bsd2 # and
-      mit
-    ];
-    maintainers = with lib.maintainers; [ fab ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d13cf1bfe036..194caf248325 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -366,8 +366,6 @@ with pkgs;
 
   octodns-providers = octodns.providers;
 
-  oletools = with python3.pkgs; toPythonApplication oletools;
-
   ollama-cpu = callPackage ../by-name/ol/ollama/package.nix { acceleration = false; };
   ollama-rocm = callPackage ../by-name/ol/ollama/package.nix { acceleration = "rocm"; };
   ollama-cuda = callPackage ../by-name/ol/ollama/package.nix { acceleration = "cuda"; };
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index a6bb0268ca66..c938f8c9e475 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11375,7 +11375,7 @@ self: super: with self; {
 
   olefile = callPackage ../development/python-modules/olefile { };
 
-  oletools = callPackage ../development/python-modules/oletools { };
+  oletools = callPackage ../by-name/ol/oletools/unwrapped.nix { };
 
   ollama = callPackage ../development/python-modules/ollama { };
 
