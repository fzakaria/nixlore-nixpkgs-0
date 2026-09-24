From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/11] python3Packages.object-ql: init at 0.1.3-unstable-2025-02-11
Date: Thu, 24 Sep 2026 10:48:24 +0000
Message-ID: <566475.patch.43b5eba7f25f@nixpkgs.nixlore.dev>
In-Reply-To: <566475@nixpkgs.nixlore.dev>
References: <566475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566475/commits/43b5eba7f25f092ce6763d7b2405a04ce8063de3
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/dsblank/object-ql
---
 .../python-modules/object-ql/default.nix      | 46 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 48 insertions(+)
 create mode 100644 pkgs/development/python-modules/object-ql/default.nix

diff --git a/pkgs/development/python-modules/object-ql/default.nix b/pkgs/development/python-modules/object-ql/default.nix
new file mode 100644
index 000000000000..d45806b80c54
--- /dev/null
+++ b/pkgs/development/python-modules/object-ql/default.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  gramps,
+  pyparsing,
+  pytestCheckHook,
+  setuptools,
+  writableTmpDirAsHomeHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "object-ql";
+  version = "0.1.3-unstable-2025-02-11";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "dsblank";
+    repo = "object-ql";
+    rev = "81809e980faed7e8a5b5ba661b6b271d18408747";
+    hash = "sha256-N1RucnR/QQvFf+RzSv45T5neU8QR2UN+nftZAy5LUkg=";
+  };
+
+  build-system = [
+    setuptools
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
+  pythonImportsCheck = [ "object_ql" ];
+
+  meta = {
+    description = "Python query system for querying objects";
+    homepage = "https://github.com/dsblank/object-ql";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ anthonyroussel ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d198ba12ee50..6afc3ccd7a79 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12506,6 +12506,8 @@ self: super: with self; {
 
   obfsproxy = callPackage ../development/python-modules/obfsproxy { };
 
+  object-ql = callPackage ../development/python-modules/object-ql { };
+
   objexplore = callPackage ../development/python-modules/objexplore { };
 
   objgraph = callPackage ../development/python-modules/objgraph {
