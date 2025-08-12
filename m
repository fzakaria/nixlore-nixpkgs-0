From: "Matt Rixman" <MatrixManAtYrService@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python312Packages.britive: init at 2.25.0
Date: Tue, 12 Aug 2025 17:20:33 +0000
Message-ID: <433144.patch.f5e5d75cec57@nixpkgs.nixlore.dev>
In-Reply-To: <433144@nixpkgs.nixlore.dev>
References: <433144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433144/commits/f5e5d75cec57529e4219876389fa3633ee7abc5c
X-GitHub-Login: MatrixManAtYrService
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix               |  6 +++
 .../python-modules/britive/default.nix        | 41 +++++++++++++++++++
 .../python-modules/colored/default.nix        |  4 +-
 .../python-modules/merge-args/default.nix     |  4 +-
 pkgs/top-level/python-packages.nix            |  6 ++-
 5 files changed, 55 insertions(+), 6 deletions(-)
 create mode 100644 pkgs/development/python-modules/britive/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 4323b94b5762..9428da7c19f4 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -15712,6 +15712,12 @@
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
diff --git a/pkgs/development/python-modules/britive/default.nix b/pkgs/development/python-modules/britive/default.nix
new file mode 100644
index 000000000000..beb8f71107b0
--- /dev/null
+++ b/pkgs/development/python-modules/britive/default.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  requests,
+  jmespath,
+}:
+
+buildPythonPackage rec {
+  pname = "britive";
+  version = "4.3.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "britive";
+    repo = "python-sdk";
+    tag = "v${version}";
+    hash = "sha256-FHKcYcvaO0KTGmTVMcJNzG1Yw8O0a0OBhYZmiYFbo14=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    requests
+    jmespath
+  ];
+
+  # Tests exist but require authentication/credentials to run
+  doCheck = false;
+
+  pythonImportsCheck = [ "britive" ];
+
+  meta = {
+    description = "A pure Python SDK for the Britive API";
+    homepage = "https://github.com/britive/python-sdk";
+    changelog = "https://github.com/britive/python-sdk/blob/main/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ matrixman ];
+  };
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
index d6ab78a93987..281ff622d6d9 100644
--- a/pkgs/development/python-modules/merge-args/default.nix
+++ b/pkgs/development/python-modules/merge-args/default.nix
@@ -32,6 +32,6 @@ buildPythonPackage rec {
     description = "Merge signatures of two functions with Advanced Python Hackery";
     homepage = "https://github.com/Kwpolska/merge_args";
     license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [ ];
+    maintainers = with lib.maintainers; [ matrixman ];
   };
-}
\ No newline at end of file
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index a876036a6a65..c0f77784bc9b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2112,6 +2112,8 @@ self: super: with self; {
 
   bring-api = callPackage ../development/python-modules/bring-api { };
 
+  britive = callPackage ../development/python-modules/britive { };
+
   broadbean = callPackage ../development/python-modules/broadbean { };
 
   broadlink = callPackage ../development/python-modules/broadlink { };
@@ -9090,10 +9092,10 @@ self: super: with self; {
 
   mercurial = toPythonModule (pkgs.mercurial.override { python3Packages = self; });
 
-  merge3 = callPackage ../development/python-modules/merge3 { };
-
   merge-args = callPackage ../development/python-modules/merge-args { };
 
+  merge3 = callPackage ../development/python-modules/merge3 { };
+
   mergecal = callPackage ../development/python-modules/mergecal { };
 
   mergedb = callPackage ../development/python-modules/mergedb { };
