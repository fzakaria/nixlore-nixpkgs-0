From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] python314Packages.multiregex: init at 2.0.3
Date: Mon, 26 Jan 2026 11:58:26 +0000
Message-ID: <483963.patch.e23f40419543@nixpkgs.nixlore.dev>
In-Reply-To: <483963@nixpkgs.nixlore.dev>
References: <483963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483963/commits/e23f40419543777e647d26796ff73a3c26abd642
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Quickly match many regexes against a string

https://github.com/quantco/multiregex
---
 .../python-modules/multiregex/default.nix     | 41 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 43 insertions(+)
 create mode 100644 pkgs/development/python-modules/multiregex/default.nix

diff --git a/pkgs/development/python-modules/multiregex/default.nix b/pkgs/development/python-modules/multiregex/default.nix
new file mode 100644
index 000000000000..caa7739cc86c
--- /dev/null
+++ b/pkgs/development/python-modules/multiregex/default.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pyahocorasick,
+  pytestCheckHook,
+  setuptools-scm,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "multiregex";
+  version = "2.0.3";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "quantco";
+    repo = "multiregex";
+    tag = version;
+    hash = "sha256-S10FJwtFNK4CarE2YAcUM38hRYTDL0Vp4B8NqGvJs5M=";
+  };
+
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
+
+  dependencies = [ pyahocorasick ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  pythonImportsCheck = [ "multiregex" ];
+
+  meta = {
+    description = "Quickly match many regexes against a string";
+    homepage = "https://github.com/quantco/multiregex";
+    changelog = "https://github.com/quantco/multiregex/blob/${src.tag}/CHANGELOG.rst";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 200a96eb4b2d..ac68f2364703 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10154,6 +10154,8 @@ self: super: with self; {
 
   multiprocess = callPackage ../development/python-modules/multiprocess { };
 
+  multiregex = callPackage ../development/python-modules/multiregex { };
+
   multiscale-spatial-image = callPackage ../development/python-modules/multiscale-spatial-image { };
 
   multiset = callPackage ../development/python-modules/multiset { };
