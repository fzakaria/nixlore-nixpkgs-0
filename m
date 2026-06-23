From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] python314Packages.types-shapely: init at 2.1.0.20260603
Date: Tue, 23 Jun 2026 17:16:46 +0000
Message-ID: <534671.patch.b8e869e5b84a@nixpkgs.nixlore.dev>
In-Reply-To: <534671@nixpkgs.nixlore.dev>
References: <534671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534671/commits/b8e869e5b84a7094e60a3ecdd415f21a83450c7f
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/types-shapely/default.nix  | 41 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 43 insertions(+)
 create mode 100644 pkgs/development/python-modules/types-shapely/default.nix

diff --git a/pkgs/development/python-modules/types-shapely/default.nix b/pkgs/development/python-modules/types-shapely/default.nix
new file mode 100644
index 000000000000..3d2c7a439f06
--- /dev/null
+++ b/pkgs/development/python-modules/types-shapely/default.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  numpy,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "types-shapely";
+  version = "2.1.0.20260603";
+  pyproject = true;
+
+  src = fetchPypi {
+    pname = "types_shapely";
+    inherit version;
+    hash = "sha256-A3PvccqowXr/C4ELgVX3RM6u7oAvbxQ40J3RyRlhIYA=";
+  };
+
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "'shapely-stubs' = [" "'*' = [" \
+      --replace-fail "setuptools>=82.0.1" "setuptools"
+  '';
+
+  build-system = [ setuptools ];
+
+  dependencies = [ numpy ];
+
+  # Module doesn't have tests
+  doCheck = false;
+
+  pythonImportsCheck = [ "shapely-stubs" ];
+
+  meta = {
+    description = "Typing stubs for shapely";
+    homepage = "https://github.com/python/typeshed";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ SuperSandro2000 ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 6c08a84cbf5c..8fb4bcc92550 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -20855,6 +20855,8 @@ self: super: with self; {
 
   types-setuptools = callPackage ../development/python-modules/types-setuptools { };
 
+  types-shapely = callPackage ../development/python-modules/types-shapely { };
+
   types-six = callPackage ../development/python-modules/types-six { };
 
   types-tabulate = callPackage ../development/python-modules/types-tabulate { };
