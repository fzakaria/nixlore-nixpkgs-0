From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.uncompresspy: init at 0.4.1
Date: Sat, 15 Nov 2025 20:49:55 +0000
Message-ID: <462040.patch.899d61fe3171@nixpkgs.nixlore.dev>
In-Reply-To: <462040@nixpkgs.nixlore.dev>
References: <462040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462040/commits/899d61fe3171696d154b6abedae59ad13af7ec9a
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/uncompresspy/default.nix   | 32 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 34 insertions(+)
 create mode 100644 pkgs/development/python-modules/uncompresspy/default.nix

diff --git a/pkgs/development/python-modules/uncompresspy/default.nix b/pkgs/development/python-modules/uncompresspy/default.nix
new file mode 100644
index 000000000000..1e453ca0d57a
--- /dev/null
+++ b/pkgs/development/python-modules/uncompresspy/default.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "uncompresspy";
+  version = "0.4.1";
+  pyproject = true;
+
+  # no tags on GitHub
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-556tZurtjUI2TYB8C6PzqK7w4Ah6m+rxpg8jqAimwUc=";
+  };
+
+  build-system = [ setuptools ];
+
+  pythonImportsCheck = [ "uncompresspy" ];
+
+  # upstream has no tests
+  doCheck = false;
+
+  meta = {
+    description = "Pure Python package for uncompressing LZW files (.Z), such as the ones created by Unix's shell tool compress";
+    homepage = "https://github.com/kYwzor/uncompresspy";
+    license = lib.licenses.bsd3;
+    maintainers = [ lib.maintainers.dotlambda ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index cfacc63e518b..b43420658b42 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -19689,6 +19689,8 @@ self: super: with self; {
 
   uncertainties = callPackage ../development/python-modules/uncertainties { };
 
+  uncompresspy = callPackage ../development/python-modules/uncompresspy { };
+
   uncompyle6 = callPackage ../development/python-modules/uncompyle6 { };
 
   undefined = callPackage ../development/python-modules/undefined { };
