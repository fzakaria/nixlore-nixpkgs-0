From: "alik" <asunnetcoglu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.picharsso: init at 2.0.1
Date: Sat, 23 May 2026 09:55:45 +0000
Message-ID: <523294.patch.bcdb39780253@nixpkgs.nixlore.dev>
In-Reply-To: <523294@nixpkgs.nixlore.dev>
References: <523294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523294/commits/bcdb39780253db1fbc6767a9b8c3af61fd218a08
X-GitHub-Login: alikaansun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/picharsso/default.nix      | 39 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 41 insertions(+)
 create mode 100644 pkgs/development/python-modules/picharsso/default.nix

diff --git a/pkgs/development/python-modules/picharsso/default.nix b/pkgs/development/python-modules/picharsso/default.nix
new file mode 100644
index 000000000000..4d2c5c4fca5a
--- /dev/null
+++ b/pkgs/development/python-modules/picharsso/default.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  setuptools,
+  click,
+  numpy,
+  pillow,
+  sty,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "picharsso";
+  version = "2.0.1";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit (finalAttrs) pname version;
+    hash = "sha256-602LGh/mknh00CNi7rJDb4a/m0/uAswKx2not2HBJ28=";
+  };
+
+  nativeBuildInputs = [ setuptools ];
+
+  propagatedBuildInputs = [
+    click
+    numpy
+    pillow
+    sty
+  ];
+
+  doCheck = false;
+
+  meta = with lib; {
+    description = "A utility for converting images to text art";
+    homepage = "https://github.com/kelvindecosta/picharsso";
+    license = licenses.mit;
+    maintainers = with maintainers; [ alikaansun ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 3d6d24c2dc04..1a8a55098f63 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13234,6 +13234,8 @@ self: super: with self; {
 
   piccolo-theme = callPackage ../development/python-modules/piccolo-theme { };
 
+  picharsso = callPackage ../development/python-modules/picharsso { };
+
   pick = callPackage ../development/python-modules/pick { };
 
   pickleshare = callPackage ../development/python-modules/pickleshare { };
