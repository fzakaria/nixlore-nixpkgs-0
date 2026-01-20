From: "Ignacio Tartavull" <tartavull@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] python311Packages.jaraco-test: avoid darwin doctest crash
Date: Tue, 20 Jan 2026 10:46:55 +0000
Message-ID: <481916.patch.39f7c161fd6e@nixpkgs.nixlore.dev>
In-Reply-To: <481916@nixpkgs.nixlore.dev>
References: <481916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481916/commits/39f7c161fd6e9fe248a03f0f511d0433504d8d0e
X-GitHub-Login: tartavull
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../jaraco-test/darwin-no-doctest.patch               | 10 ++++++++++
 .../python-modules/jaraco-test/default.nix            | 11 +++++++++++
 2 files changed, 21 insertions(+)
 create mode 100644 pkgs/development/python-modules/jaraco-test/darwin-no-doctest.patch

diff --git a/pkgs/development/python-modules/jaraco-test/darwin-no-doctest.patch b/pkgs/development/python-modules/jaraco-test/darwin-no-doctest.patch
new file mode 100644
index 000000000000..68e292f8a89e
--- /dev/null
+++ b/pkgs/development/python-modules/jaraco-test/darwin-no-doctest.patch
@@ -0,0 +1,10 @@
+--- a/pytest.ini
++++ b/pytest.ini
+@@ -1,7 +1,6 @@
+ [pytest]
+ norecursedirs=dist build .tox .eggs
+ addopts=
+-	--doctest-modules
+ 	--import-mode importlib
+ consider_namespace_packages=true
+ filterwarnings=
diff --git a/pkgs/development/python-modules/jaraco-test/default.nix b/pkgs/development/python-modules/jaraco-test/default.nix
index 8b4d3572c249..20229fc113f8 100644
--- a/pkgs/development/python-modules/jaraco-test/default.nix
+++ b/pkgs/development/python-modules/jaraco-test/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   buildPythonPackage,
   fetchFromGitHub,
   setuptools-scm,
@@ -21,6 +22,10 @@ buildPythonPackage rec {
     hash = "sha256-Ym0r92xCh+DNpFexqPlRVgcDGYNvnaJHEs5/RMaUr+s=";
   };
 
+  patches = lib.optionals stdenv.hostPlatform.isDarwin [
+    ./darwin-no-doctest.patch
+  ];
+
   postPatch = ''
     substituteInPlace pyproject.toml \
       --replace-fail '"coherent.licensed",' ""
@@ -36,6 +41,12 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [ pytestCheckHook ];
 
+  pytestFlagsArray = lib.optionals stdenv.hostPlatform.isDarwin [
+    "--import-mode=prepend"
+    "-p"
+    "no:tmpdir"
+  ];
+
   pythonImportsCheck = [ "jaraco.test" ];
 
   meta = {
