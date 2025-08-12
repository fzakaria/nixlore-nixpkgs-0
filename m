From: "Matt Rixman" <MatrixManAtYrService@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] pybritive: init at 1.1.2
Date: Tue, 12 Aug 2025 17:23:16 +0000
Message-ID: <433145.patch.80a50b4f2300@nixpkgs.nixlore.dev>
In-Reply-To: <433145@nixpkgs.nixlore.dev>
References: <433145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433145/commits/80a50b4f23003729413db30d0e4dbeadbe790994
X-GitHub-Login: MatrixManAtYrService
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix               | 12 ++---
 pkgs/by-name/py/pybritive/package.nix         | 53 +++++++++++++++++++
 .../python-modules/britive/default.nix        |  2 +-
 .../python-modules/colored/default.nix        |  4 +-
 .../python-modules/merge-args/default.nix     |  2 +-
 pkgs/top-level/python-packages.nix            |  8 +--
 6 files changed, 67 insertions(+), 14 deletions(-)
 create mode 100644 pkgs/by-name/py/pybritive/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 9e7be31ce771..5925546d0232 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -15146,12 +15146,6 @@
     github = "m1dugh";
     githubId = 42266017;
   };
-  matrixman = {
-    name = "Matt Rixman";
-    email = "nixpkgs@matt.rixman.org";
-    github = "MatrixManAtYrService";
-    githubId = 5834582;
-  };
   ma27 = {
     email = "maximilian@mbosch.me";
     matrix = "@ma27:nicht-so.sexy";
@@ -15734,6 +15728,12 @@
     githubId = 155603;
     name = "Maren van Otterdijk";
   };
+  matrixman = {
+    name = "Matt Rixman";
+    email = "nixpkgs@matt.rixman.org";
+    github = "MatrixManAtYrService";
+    githubId = 5834582;
+  };
   matrss = {
     name = "Matthias Riße";
     email = "matthias.risze@t-online.de";
diff --git a/pkgs/by-name/py/pybritive/package.nix b/pkgs/by-name/py/pybritive/package.nix
new file mode 100644
index 000000000000..081379920e48
--- /dev/null
+++ b/pkgs/by-name/py/pybritive/package.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  python3Packages,
+  fetchurl,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "pybritive";
+  version = "2.2.3";
+  pyproject = true;
+
+  src = fetchurl {
+    url = "https://github.com/britive/python-cli/releases/download/v${version}/pybritive-${version}.tar.gz";
+    hash = "sha256-yKV5l3g1flGFobMExXJe1FKFmGJnDadqmgqf0OfZMqQ=";
+  };
+
+  build-system = with python3Packages; [
+    setuptools
+  ];
+
+  dependencies = with python3Packages; [
+    britive
+    click
+    colored
+    cryptography
+    jmespath
+    merge-args
+    pyjwt
+    python-dateutil
+    pyyaml
+    requests
+    tabulate
+    toml
+  ];
+
+  nativeCheckInputs = with python3Packages; [
+    pytestCheckHook
+  ];
+
+  # CLI tests may require authentication
+  doCheck = false;
+
+  pythonImportsCheck = [ "pybritive" ];
+
+  meta = {
+    description = "A pure Python CLI for Britive";
+    homepage = "https://github.com/britive/python-cli";
+    changelog = "https://github.com/britive/python-cli/blob/main/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ matrixman ];
+    mainProgram = "pybritive";
+  };
+}
diff --git a/pkgs/development/python-modules/britive/default.nix b/pkgs/development/python-modules/britive/default.nix
index 683a95b48919..beb8f71107b0 100644
--- a/pkgs/development/python-modules/britive/default.nix
+++ b/pkgs/development/python-modules/britive/default.nix
@@ -38,4 +38,4 @@ buildPythonPackage rec {
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ matrixman ];
   };
-}
\ No newline at end of file
+}
diff --git a/pkgs/development/python-modules/colored/default.nix b/pkgs/development/python-modules/colored/default.nix
index 67d966989f13..18306a65bb98 100644
--- a/pkgs/development/python-modules/colored/default.nix
+++ b/pkgs/development/python-modules/colored/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage rec {
   pname = "colored";
-  version = "2.3.1";
+  version = "2.2.3";
   format = "pyproject";
 
   src = fetchFromGitLab {
     owner = "dslackw";
     repo = "colored";
     rev = "refs/tags/${version}";
-    hash = "sha256-PPaPw7pCZJeBz6h5omZ+kcRXsqi6ncLYGM7FNfZ0r4w=";
+    hash = "sha256-4APFAIN+cmPPd6qbqVC9iU4YntNEjoPbJXZywG1hsBY=";
   };
 
   nativeBuildInputs = [ flit-core ];
diff --git a/pkgs/development/python-modules/merge-args/default.nix b/pkgs/development/python-modules/merge-args/default.nix
index ee954489438c..281ff622d6d9 100644
--- a/pkgs/development/python-modules/merge-args/default.nix
+++ b/pkgs/development/python-modules/merge-args/default.nix
@@ -34,4 +34,4 @@ buildPythonPackage rec {
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ matrixman ];
   };
-}
\ No newline at end of file
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d8259bb54560..0f1b1df449ef 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2114,10 +2114,10 @@ self: super: with self; {
 
   brian2 = callPackage ../development/python-modules/brian2 { };
 
-  britive = callPackage ../development/python-modules/britive { };
-
   bring-api = callPackage ../development/python-modules/bring-api { };
 
+  britive = callPackage ../development/python-modules/britive { };
+
   broadbean = callPackage ../development/python-modules/broadbean { };
 
   broadlink = callPackage ../development/python-modules/broadlink { };
@@ -9104,10 +9104,10 @@ self: super: with self; {
 
   mercurial = toPythonModule (pkgs.mercurial.override { python3Packages = self; });
 
-  merge3 = callPackage ../development/python-modules/merge3 { };
-
   merge-args = callPackage ../development/python-modules/merge-args { };
 
+  merge3 = callPackage ../development/python-modules/merge3 { };
+
   mergecal = callPackage ../development/python-modules/mergecal { };
 
   mergedb = callPackage ../development/python-modules/mergedb { };
