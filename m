From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/11] python3Packages.gramps-ql: init at 0.5.0
Date: Thu, 24 Sep 2026 10:48:23 +0000
Message-ID: <566475.patch.ede07026d199@nixpkgs.nixlore.dev>
In-Reply-To: <566475@nixpkgs.nixlore.dev>
References: <566475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566475/commits/ede07026d199348bdabbb910abc0eee5a9ee8275
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/DavidMStraub/gramps-ql
---
 .../python-modules/gramps-ql/default.nix      | 49 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 51 insertions(+)
 create mode 100644 pkgs/development/python-modules/gramps-ql/default.nix

diff --git a/pkgs/development/python-modules/gramps-ql/default.nix b/pkgs/development/python-modules/gramps-ql/default.nix
new file mode 100644
index 000000000000..6ad1e8f6ea25
--- /dev/null
+++ b/pkgs/development/python-modules/gramps-ql/default.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  gramps,
+  pyparsing,
+  pytestCheckHook,
+  setuptools-scm,
+  setuptools,
+  writableTmpDirAsHomeHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "gramps-ql";
+  version = "0.5.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "DavidMStraub";
+    repo = "gramps-ql";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-EBmReELjLWjV+xqbMbPg9yiBf5TP4V2GmoXABzb4f3s=";
+  };
+
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
+
+  dependencies = [
+    gramps
+    pyparsing
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    writableTmpDirAsHomeHook
+  ];
+
+  pythonImportsCheck = [ "gramps_ql" ];
+
+  meta = {
+    description = "GQL - the Gramps Query Language";
+    homepage = "https://github.com/DavidMStraub/gramps-ql";
+    changelog = "https://github.com/DavidMStraub/gramps-ql/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ anthonyroussel ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 7f8c1f546dc2..d198ba12ee50 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7334,6 +7334,8 @@ self: super: with self; {
 
   gramps-gedcom7 = callPackage ../development/python-modules/gramps-gedcom7 { };
 
+  gramps-ql = callPackage ../development/python-modules/gramps-ql { };
+
   grandalf = callPackage ../development/python-modules/grandalf { };
 
   granian = callPackage ../development/python-modules/granian { };
