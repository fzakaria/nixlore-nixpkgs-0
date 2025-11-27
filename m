From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/19] python313Packages.dissect-apfs: init at 1.0.1
Date: Thu, 27 Nov 2025 19:02:28 +0000
Message-ID: <465706.patch.618c18ac87b9@nixpkgs.nixlore.dev>
In-Reply-To: <465706@nixpkgs.nixlore.dev>
References: <465706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465706/commits/618c18ac87b9a4f59ef19f5663d9a51951921411
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Dissect module implementing a parser for APFS

https://github.com/fox-it/dissect.apfs
---
 .../python-modules/dissect-apfs/default.nix   | 56 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 58 insertions(+)
 create mode 100644 pkgs/development/python-modules/dissect-apfs/default.nix

diff --git a/pkgs/development/python-modules/dissect-apfs/default.nix b/pkgs/development/python-modules/dissect-apfs/default.nix
new file mode 100644
index 000000000000..a47cb0989005
--- /dev/null
+++ b/pkgs/development/python-modules/dissect-apfs/default.nix
@@ -0,0 +1,56 @@
+{
+  lib,
+  asn1crypto,
+  buildPythonPackage,
+  dissect-cstruct,
+  dissect-fve,
+  dissect-util,
+  fetchFromGitHub,
+  pycryptodome,
+  pytestCheckHook,
+  setuptools-scm,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "dissect-apfs";
+  version = "1.0.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "fox-it";
+    repo = "dissect.apfs";
+    tag = version;
+    hash = "sha256-w8R8hoj3pqP0cKCd2S8jz8IRwxRp6eVN0xb0/6E2aKw=";
+  };
+
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
+
+  dependencies = [
+    asn1crypto
+    dissect-fve
+    dissect-cstruct
+    dissect-util
+    pycryptodome
+  ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  pythonImportsCheck = [ "dissect.apfs" ];
+
+  disabledTestPaths = [
+    # Bad file
+    "tests/test_apfs.py"
+  ];
+
+  meta = with lib; {
+    description = "Dissect module implementing a parser for APFS";
+    homepage = "https://github.com/fox-it/dissect.apfs";
+    changelog = "https://github.com/fox-it/dissect.apfs/releases/tag/${src.tag}";
+    license = licenses.agpl3Only;
+    maintainers = with maintainers; [ fab ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 4ef277c2d54d..180fde65477a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3837,6 +3837,8 @@ self: super: with self; {
 
   dissect = callPackage ../development/python-modules/dissect { };
 
+  dissect-apfs = callPackage ../development/python-modules/dissect-apfs { };
+
   dissect-archive = callPackage ../development/python-modules/dissect-archive { };
 
   dissect-btrfs = callPackage ../development/python-modules/dissect-btrfs { };
