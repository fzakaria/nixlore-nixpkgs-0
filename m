From: "Gurjaka" <esartia.gurika@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] python313Packages.trec-car-tools: init at unstable-2025-08-31
Date: Thu, 04 Sep 2025 11:11:28 +0000
Message-ID: <440120.patch.75fb178d55cc@nixpkgs.nixlore.dev>
In-Reply-To: <440120@nixpkgs.nixlore.dev>
References: <440120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440120/commits/75fb178d55cc651f5ab0b0a44522d6fdb826d1e7
X-GitHub-Login: Gurjaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/trec-car-tools/default.nix | 40 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 42 insertions(+)
 create mode 100644 pkgs/development/python-modules/trec-car-tools/default.nix

diff --git a/pkgs/development/python-modules/trec-car-tools/default.nix b/pkgs/development/python-modules/trec-car-tools/default.nix
new file mode 100644
index 000000000000..4ba79f59f8ee
--- /dev/null
+++ b/pkgs/development/python-modules/trec-car-tools/default.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  buildPythonPackage,
+  setuptools,
+  cbor,
+  numpy,
+  fetchFromGitHub,
+}:
+buildPythonPackage {
+  pname = "trec-car-tools";
+  version = "2.6-unstable-2025-08-31";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "Gurjaka";
+    repo = "trec-car-tools";
+    rev = "45c13c29d9729b201e09cf8ae5327cf25217d2ed";
+    hash = "sha256-bivSQOSDC3v4Ex/XAHSqjiwKai24h0rcxa6+BpcefOM=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    cbor
+    numpy
+  ];
+
+  pythonImportsCheck = [
+    "trec_car"
+  ];
+
+  meta = {
+    description = "Tools for working with the TREC CAR dataset";
+    homepage = "https://github.com/Gurjaka/trec-car-tools";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ gurjaka ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ee78ffe7ac19..86da973b1543 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -18542,6 +18542,8 @@ self: super: with self; {
 
   travispy = callPackage ../development/python-modules/travispy { };
 
+  trec-car-tools = callPackage ../development/python-modules/trec-car-tools { };
+
   trectools = callPackage ../development/python-modules/trectools { };
 
   tree-sitter = callPackage ../development/python-modules/tree-sitter { };
