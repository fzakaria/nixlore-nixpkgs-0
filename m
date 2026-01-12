From: "t4ccer" <t4ccer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aristotle: init at 2.1.0
Date: Mon, 12 Jan 2026 21:19:38 +0000
Message-ID: <479492.patch.527541eae0f1@nixpkgs.nixlore.dev>
In-Reply-To: <479492@nixpkgs.nixlore.dev>
References: <479492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479492/commits/527541eae0f1ea67c44c7bf6c534f752821560cb
X-GitHub-Login: t4ccer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/aristotlelib/default.nix   | 47 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 51 insertions(+)
 create mode 100644 pkgs/development/python-modules/aristotlelib/default.nix

diff --git a/pkgs/development/python-modules/aristotlelib/default.nix b/pkgs/development/python-modules/aristotlelib/default.nix
new file mode 100644
index 000000000000..536090e73c6f
--- /dev/null
+++ b/pkgs/development/python-modules/aristotlelib/default.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  setuptools,
+  pydantic,
+  httpx,
+  pathspec,
+}:
+
+buildPythonPackage rec {
+  pname = "aristotlelib";
+  version = "2.1.0";
+
+  format = "wheel";
+
+  __structuredAttrs = true;
+
+  src = fetchPypi {
+    inherit pname version format;
+    hash = "sha256-8pDI4LdLFbW1tDLbbdeRWtyPSf6D7+8P0vLqU7XDNVU=";
+
+    # No source is distributed on PyPI
+    dist = "py3";
+    python = "py3";
+    platform = "any";
+    abi = "none";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    pydantic
+    httpx
+    pathspec
+  ];
+
+  pythonImportsCheck = [ "aristotlelib" ];
+
+  meta = {
+    description = "Python library for automated theorem proving with Lean";
+    homepage = "https://aristotle.harmonic.fun";
+    license = lib.licenses.unfree;
+    maintainers = with lib.maintainers; [ t4ccer ];
+    mainProgram = "aristotle";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5b1e4c87fc3a..9c77a251ceed 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1281,6 +1281,8 @@ with pkgs;
 
   arduino = arduino-core.override { withGui = true; };
 
+  aristotle = with python3Packages; toPythonApplication aristotlelib;
+
   arpack-mpi = arpack.override { useMpi = true; };
 
   authentik-outposts = recurseIntoAttrs (callPackages ../by-name/au/authentik/outposts.nix { });
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ef5dea667994..dba4f08f51e9 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1315,6 +1315,8 @@ self: super: with self; {
 
   ariadne = callPackage ../development/python-modules/ariadne { };
 
+  aristotlelib = callPackage ../development/python-modules/aristotlelib { };
+
   arpeggio = callPackage ../development/python-modules/arpeggio { };
 
   arpy = callPackage ../development/python-modules/arpy { };
