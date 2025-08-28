From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] python3.pkgs.parsnip: init at 0.4.0
Date: Thu, 28 Aug 2025 03:29:40 +0000
Message-ID: <437765.patch.f1f6b55f1921@nixpkgs.nixlore.dev>
In-Reply-To: <437765@nixpkgs.nixlore.dev>
References: <437765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437765/commits/f1f6b55f192152809a8a0e991cc63c5871f49cc0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/parsnip/default.nix        | 44 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 46 insertions(+)
 create mode 100644 pkgs/development/python-modules/parsnip/default.nix

diff --git a/pkgs/development/python-modules/parsnip/default.nix b/pkgs/development/python-modules/parsnip/default.nix
new file mode 100644
index 000000000000..e9dcf670fbeb
--- /dev/null
+++ b/pkgs/development/python-modules/parsnip/default.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  wheel,
+  more-itertools,
+  numpy,
+}:
+
+buildPythonPackage rec {
+  pname = "parsnip";
+  version = "0.4.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "glotzerlab";
+    repo = "parsnip";
+    rev = "v${version}";
+    hash = "sha256-Nac0afep7+HkpSBpqClHpPFSc8H3g8l4q067RQe5K54=";
+  };
+
+  build-system = [
+    setuptools
+    wheel
+  ];
+
+  dependencies = [
+    more-itertools
+    numpy
+  ];
+
+  pythonImportsCheck = [
+    "parsnip"
+  ];
+
+  meta = {
+    description = "Lightweight, performant library for parsing CIF files in Python";
+    homepage = "https://github.com/glotzerlab/parsnip";
+    changelog = "https://github.com/glotzerlab/parsnip/blob/${src.rev}/changelog.rst";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ doronbehar ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9ebff811a85c..a33c0c0c43a4 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11320,6 +11320,8 @@ self: super: with self; {
 
   parsley = callPackage ../development/python-modules/parsley { };
 
+  parsnip = callPackage ../development/python-modules/parsnip { };
+
   parso = callPackage ../development/python-modules/parso { };
 
   parsy = callPackage ../development/python-modules/parsy { };
