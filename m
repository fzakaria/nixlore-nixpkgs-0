From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] python312Packages.pyarrow-ops: init at 0.0.8
Date: Sun, 21 Jul 2024 04:47:06 +0000
Message-ID: <328819.patch.c3e35e538908@nixpkgs.nixlore.dev>
In-Reply-To: <328819@nixpkgs.nixlore.dev>
References: <328819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328819/commits/c3e35e5389080ece3a9bfd99428fdc95a8790db4
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fix style
---
 .../python-modules/pyarrow-ops/default.nix    | 44 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 46 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyarrow-ops/default.nix

diff --git a/pkgs/development/python-modules/pyarrow-ops/default.nix b/pkgs/development/python-modules/pyarrow-ops/default.nix
new file mode 100644
index 000000000000..8ed2c6b79f4e
--- /dev/null
+++ b/pkgs/development/python-modules/pyarrow-ops/default.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  numpy,
+  cython,
+  pyarrow,
+  geoarrow-pandas,
+  geoarrow-pyarrow,
+}:
+
+buildPythonPackage {
+  pname = "pyarrow-ops";
+  version = "0.0.8";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "TomScheffers";
+    repo = "pyarrow_ops";
+    rev = "d8ee38e47ed064a5e8179d53086ac5ed67c44e6a";
+    hash = "sha256-g3dFAviGSafK2mLWgF4zhXHW8ffBnoQheeC+whAOLRY=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    numpy
+    cython
+    pyarrow
+    geoarrow-pandas
+    geoarrow-pyarrow
+  ];
+
+  doCheck = false; # no tests
+  pythonImportsCheck = [ "pyarrow_ops" ];
+
+  meta = {
+    description = "Convenient pyarrow operations following the Pandas API";
+    homepage = "https://github.com/TomScheffers/pyarrow_ops";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ sigmanificient ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 66485136dbee..cb8c66cd1a8e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11685,6 +11685,8 @@ self: super: with self; {
 
   pyarrow-hotfix = callPackage ../development/python-modules/pyarrow-hotfix { };
 
+  pyarrow-ops = callPackage ../development/python-modules/pyarrow-ops { };
+
   pyasn = callPackage ../development/python-modules/pyasn { };
 
   pyasn1 = callPackage ../development/python-modules/pyasn1 { };
