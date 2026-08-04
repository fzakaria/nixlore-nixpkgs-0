From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.oci-lexer-parser: init at 0.1.2-unstable-2026-08-03
Date: Tue, 04 Aug 2026 22:38:40 +0000
Message-ID: <549324.patch.1b7556802f42@nixpkgs.nixlore.dev>
In-Reply-To: <549324@nixpkgs.nixlore.dev>
References: <549324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549324/commits/1b7556802f42f6fa24b57a6020956c1d67de16af
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Utility to convert OCI IAM Policy Statements and Dynamic Group Matching
Rules to serialized JSON output

https://github.com/NetSPI/oci-lexer-parser
---
 .../oci-lexer-parser/default.nix              | 42 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 44 insertions(+)
 create mode 100644 pkgs/development/python-modules/oci-lexer-parser/default.nix

diff --git a/pkgs/development/python-modules/oci-lexer-parser/default.nix b/pkgs/development/python-modules/oci-lexer-parser/default.nix
new file mode 100644
index 000000000000..b8784f926d83
--- /dev/null
+++ b/pkgs/development/python-modules/oci-lexer-parser/default.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  antlr4-python3-runtime,
+  pytestCheckHook,
+  nix-update-script,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "oci-lexer-parser";
+  version = "0.1.2-unstable-2026-08-03";
+  pyproject = true;
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "NetSPI";
+    repo = "oci-lexer-parser";
+    # https://github.com/NetSPI/oci-lexer-parser/issues/15
+    rev = "bc3c90c411009cf12ad44690d4ad2a0b172f9f1b";
+    hash = "sha256-AAOPMR94zH57pW5S8NAjzakXR3CyI5kLFXwfvOoOn4c=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [ antlr4-python3-runtime ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  pythonImportsCheck = [ "oci_lexer_parser" ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Utility to convert OCI IAM Policy Statements and Dynamic Group Matching Rules to serialized JSON output";
+    homepage = "https://github.com/NetSPI/oci-lexer-parser";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index df6b03ec5ba0..6c9965bbc0f9 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12017,6 +12017,8 @@ self: super: with self; {
 
   oci = callPackage ../development/python-modules/oci { };
 
+  oci-lexer-parser = callPackage ../development/python-modules/oci-lexer-parser { };
+
   ocifs = callPackage ../development/python-modules/ocifs { };
 
   ocrmypdf = callPackage ../development/python-modules/ocrmypdf { tesseract = pkgs.tesseract5; };
