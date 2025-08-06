From: "Hendrik Heil" <hendrik@stafftastic.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] python3Packages.pylabeladjust: init at 0.1.13
Date: Wed, 06 Aug 2025 09:55:34 +0000
Message-ID: <431406.patch.6b2fb5ff6683@nixpkgs.nixlore.dev>
In-Reply-To: <431406@nixpkgs.nixlore.dev>
References: <431406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431406/commits/6b2fb5ff6683c50cf99f31b303d6d54b35377c3b
X-GitHub-Login: hendrikheil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pylabeladjust/default.nix  | 37 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/development/python-modules/pylabeladjust/default.nix

diff --git a/pkgs/development/python-modules/pylabeladjust/default.nix b/pkgs/development/python-modules/pylabeladjust/default.nix
new file mode 100644
index 000000000000..1504f4020606
--- /dev/null
+++ b/pkgs/development/python-modules/pylabeladjust/default.nix
@@ -0,0 +1,37 @@
+{
+  buildPythonPackage,
+  fetchPypi,
+  lib,
+  matplotlib,
+  pandas,
+  poetry-core,
+  pyqtree,
+  tqdm,
+}:
+
+buildPythonPackage rec {
+  pname = "pylabeladjust";
+  version = "0.1.13";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-I8H5+AlsXH3p+nlnjOcpyjcwuI2XmZf6JOmcA3pI9Zs=";
+  };
+
+  build-system = [ poetry-core ];
+
+  dependencies = [
+    pyqtree
+    tqdm
+    pandas
+    matplotlib
+  ];
+
+  meta = {
+    description = "Gephi's Label-Adjust algorithm ported to python";
+    homepage = "https://github.com/MNoichl/pylabeladjust";
+    license = lib.licenses.gpl3;
+    maintainers = with lib.maintainers; [ hendrikheil ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 0c4854480908..044fea30c040 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13088,6 +13088,8 @@ self: super: with self; {
 
   pykwb = callPackage ../development/python-modules/pykwb { };
 
+  pylabeladjust = callPackage ../development/python-modules/pylabeladjust { };
+
   pylacrosse = callPackage ../development/python-modules/pylacrosse { };
 
   pylacus = callPackage ../development/python-modules/pylacus { };
