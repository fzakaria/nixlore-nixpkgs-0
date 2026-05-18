From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.readerwriterlock: init at 1.0.9
Date: Mon, 18 May 2026 05:51:19 +0000
Message-ID: <521452.patch.5d889bec9ddf@nixpkgs.nixlore.dev>
In-Reply-To: <521452@nixpkgs.nixlore.dev>
References: <521452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521452/commits/5d889bec9ddf30056316980754574b88398863ae
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../readerwriterlock/default.nix              | 47 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 49 insertions(+)
 create mode 100644 pkgs/development/python-modules/readerwriterlock/default.nix

diff --git a/pkgs/development/python-modules/readerwriterlock/default.nix b/pkgs/development/python-modules/readerwriterlock/default.nix
new file mode 100644
index 000000000000..68ebefb26605
--- /dev/null
+++ b/pkgs/development/python-modules/readerwriterlock/default.nix
@@ -0,0 +1,47 @@
+{
+  buildPythonPackage,
+  fetchFromGitHub,
+  lib,
+  pythonOlder,
+  setuptools,
+  typing-extensions,
+  unittestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "readerwriterlock";
+  version = "1.0.9";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "elarivie";
+    repo = "pyReaderWriterLock";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-8FC+4aDgGpF1BmOdlkFtMy7OfWdSmvn9fjKXSmmeJlg=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    typing-extensions
+  ];
+
+  pythonImportsCheck = [ "readerwriterlock" ];
+
+  nativeCheckInputs = [
+    unittestCheckHook
+  ];
+
+  unittestFlags = [ "tests" ];
+
+  # RuntimeError: There is no current event loop in thread 'MainThread'.
+  doCheck = pythonOlder "3.14";
+
+  meta = {
+    changelog = "https://github.com/elarivie/pyReaderWriterLock/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    description = "Python 3 implementation of the Readers-writers problem";
+    homepage = "https://github.com/elarivie/pyReaderWriterLock";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.dotlambda ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 75a1ff10b2df..83b3268d35ec 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -16775,6 +16775,8 @@ self: super: with self; {
 
   readchar = callPackage ../development/python-modules/readchar { };
 
+  readerwriterlock = callPackage ../development/python-modules/readerwriterlock { };
+
   readlike = callPackage ../development/python-modules/readlike { };
 
   readmdict = callPackage ../development/python-modules/readmdict { };
