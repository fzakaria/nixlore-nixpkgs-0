From: "DrymarchonShaun" <DrymarchonShaun@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.python-unrar: init at 0.4
Date: Sun, 03 Aug 2025 01:46:18 +0000
Message-ID: <430510.patch.d24a50147c89@nixpkgs.nixlore.dev>
In-Reply-To: <430510@nixpkgs.nixlore.dev>
References: <430510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430510/commits/d24a50147c898894abfe47655ce9809293305e3a
X-GitHub-Login: DrymarchonShaun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/python-unrar/default.nix   | 46 +++++++++++++++++++
 .../python-unrar/use_nix_unrar_path.patch     | 13 ++++++
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 61 insertions(+)
 create mode 100644 pkgs/development/python-modules/python-unrar/default.nix
 create mode 100644 pkgs/development/python-modules/python-unrar/use_nix_unrar_path.patch

diff --git a/pkgs/development/python-modules/python-unrar/default.nix b/pkgs/development/python-modules/python-unrar/default.nix
new file mode 100644
index 000000000000..1b1244d90e59
--- /dev/null
+++ b/pkgs/development/python-modules/python-unrar/default.nix
@@ -0,0 +1,46 @@
+{
+  stdenv,
+  lib,
+  replaceVars,
+  buildPythonPackage,
+  fetchPypi,
+  unrar,
+  pytestCheckHook,
+  setuptools,
+}:
+buildPythonPackage rec {
+  pname = "python-unrar";
+  version = "0.4";
+  pyproject = true;
+
+  src = fetchPypi {
+    pname = "unrar";
+    inherit version;
+    hash = "sha256-skRHpbkwJL5gDvglVmi6I6MPRRF2V3tpFVnqE1n30WQ=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  patches = [
+    (replaceVars ./use_nix_unrar_path.patch {
+      unrar_lib_path = "${unrar}/lib/libunrar${stdenv.hostPlatform.extensions.sharedLibrary}";
+    })
+  ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  doCheck = true;
+
+  pythonImportsCheck = [ "unrar" ];
+
+  meta = {
+    homepage = "http://github.com/matiasb/python-unrar";
+    changelog = "https://github.com/matiasb/python-unrar/releases/tag/v${version}";
+    description = "Wrapper for UnRAR library, plus a rarfile module on top of it";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ DrymarchonShaun ];
+    platforms = lib.platforms.linux;
+  };
+}
diff --git a/pkgs/development/python-modules/python-unrar/use_nix_unrar_path.patch b/pkgs/development/python-modules/python-unrar/use_nix_unrar_path.patch
new file mode 100644
index 000000000000..590315038abd
--- /dev/null
+++ b/pkgs/development/python-modules/python-unrar/use_nix_unrar_path.patch
@@ -0,0 +1,13 @@
+diff --git a/unrar/unrarlib.py b/unrar/unrarlib.py
+index 06df081..22c1dde 100644
+--- a/unrar/unrarlib.py
++++ b/unrar/unrarlib.py
+@@ -31,7 +31,7 @@ __all__ = ["RAROpenArchiveDataEx", "RARHeaderDataEx", "RAROpenArchiveEx",
+            "dostime_to_timetuple"]
+ 
+ 
+-lib_path = os.environ.get('UNRAR_LIB_PATH', None)
++lib_path = "@unrar_lib_path@"
+ 
+ # find and load unrar library
+ unrarlib = None
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index bcace84c7fdc..7858f2552348 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -15367,6 +15367,8 @@ self: super: with self; {
 
   python-ulid = callPackage ../development/python-modules/python-ulid { };
 
+  python-unrar = callPackage ../development/python-modules/python-unrar { inherit (pkgs) unrar; };
+
   python-utils = callPackage ../development/python-modules/python-utils { };
 
   python-vagrant = callPackage ../development/python-modules/python-vagrant { };
