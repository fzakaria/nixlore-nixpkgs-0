From: "Fabian Affolter" <fabian@affolter-engineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python313Packages.dissect-cramfs: init at 1.0
Date: Tue, 23 Sep 2025 15:18:14 +0000
Message-ID: <445562.patch.01f8cc61fe81@nixpkgs.nixlore.dev>
In-Reply-To: <445562@nixpkgs.nixlore.dev>
References: <445562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445562/commits/01f8cc61fe8160612528f1c98732170786d31168
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Dissect module implementing a parser for the CRAMFS file system

https://github.com/fox-it/dissect.cramfs
---
 .../python-modules/dissect-cramfs/default.nix | 45 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 47 insertions(+)
 create mode 100644 pkgs/development/python-modules/dissect-cramfs/default.nix

diff --git a/pkgs/development/python-modules/dissect-cramfs/default.nix b/pkgs/development/python-modules/dissect-cramfs/default.nix
new file mode 100644
index 000000000000..378814bee641
--- /dev/null
+++ b/pkgs/development/python-modules/dissect-cramfs/default.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  buildPythonPackage,
+  dissect-cstruct,
+  dissect-util,
+  fetchFromGitHub,
+  setuptools,
+  setuptools-scm,
+}:
+
+buildPythonPackage rec {
+  pname = "dissect-cramfs";
+  version = "1.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "fox-it";
+    repo = "dissect.cramfs";
+    tag = version;
+    hash = "sha256-0BHt7v2sI9uxZFUVsTkPZHy+wC6twaHeBmgH04anmp0=";
+  };
+
+  nativeBuildInputs = [
+    setuptools
+    setuptools-scm
+  ];
+
+  propagatedBuildInputs = [
+    dissect-cstruct
+    dissect-util
+  ];
+
+  # Issue with the test file handling
+  doCheck = false;
+
+  pythonImportsCheck = [ "dissect.cramfs" ];
+
+  meta = with lib; {
+    description = "Dissect module implementing a parser for the CRAMFS file system";
+    homepage = "https://github.com/fox-it/dissect.cramfs";
+    changelog = "https://github.com/fox-it/dissect.crmfs/releases/tag/${src.tag}";
+    license = licenses.agpl3Only;
+    maintainers = with maintainers; [ fab ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 0fa2df7e9269..0acdb846b369 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3715,6 +3715,8 @@ self: super: with self; {
 
   dissect-cobaltstrike = callPackage ../development/python-modules/dissect-cobaltstrike { };
 
+  dissect-cramfs = callPackage ../development/python-modules/dissect-cramfs { };
+
   dissect-cstruct = callPackage ../development/python-modules/dissect-cstruct { };
 
   dissect-esedb = callPackage ../development/python-modules/dissect-esedb { };
