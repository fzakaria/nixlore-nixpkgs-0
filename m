From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.affine-gaps: init at 0.2.3
Date: Wed, 24 Sep 2025 08:13:22 +0000
Message-ID: <445741.patch.e52b1e1085ca@nixpkgs.nixlore.dev>
In-Reply-To: <445741@nixpkgs.nixlore.dev>
References: <445741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445741/commits/e52b1e1085cab96c59504d8387e5952629bbc3cd
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/affine-gaps/default.nix    | 49 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 51 insertions(+)
 create mode 100644 pkgs/development/python-modules/affine-gaps/default.nix

diff --git a/pkgs/development/python-modules/affine-gaps/default.nix b/pkgs/development/python-modules/affine-gaps/default.nix
new file mode 100644
index 000000000000..ac5bce042918
--- /dev/null
+++ b/pkgs/development/python-modules/affine-gaps/default.nix
@@ -0,0 +1,49 @@
+{
+  biopython,
+  buildPythonPackage,
+  colorama,
+  fetchFromGitHub,
+  hatchling,
+  lib,
+  numpy,
+  pytest-repeat,
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "affine-gaps";
+  version = "0.2.3";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "gata-bio";
+    repo = "affine-gaps";
+    tag = "v${version}";
+    hash = "sha256-GP6Ahp1LQYnKp9V7jDEeFsntMC9Qav5kWm+5bSldtyM=";
+  };
+
+  build-system = [ hatchling ];
+
+  dependencies = [
+    colorama
+    numpy
+  ];
+
+  pythonImportsCheck = [ "affine_gaps" ];
+
+  nativeCheckInputs = [
+    biopython
+    pytest-repeat
+    pytestCheckHook
+  ];
+
+  enabledTestPaths = [ "test.py" ];
+
+  meta = {
+    changelog = "https://github.com/gata-bio/affine-gaps/releases/tag/${src.tag}";
+    homepage = "https://github.com/gata-bio/affine-gaps";
+    license = lib.licenses.asl20;
+    mainProgram = "affine-gaps";
+    maintainers = [ lib.maintainers.dotlambda ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 4f0135c1ca6d..5f28d4f932eb 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -122,6 +122,8 @@ self: super: with self; {
 
   affine = callPackage ../development/python-modules/affine { };
 
+  affine-gaps = callPackage ../development/python-modules/affine-gaps { };
+
   afsapi = callPackage ../development/python-modules/afsapi { };
 
   agate = callPackage ../development/python-modules/agate { };
