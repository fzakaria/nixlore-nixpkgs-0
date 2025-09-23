From: "Thane Gill" <me@thanegill.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.panzi-json-logic: init at 1.0.1
Date: Tue, 23 Sep 2025 23:32:42 +0000
Message-ID: <445661.patch.f5ec4b277fd5@nixpkgs.nixlore.dev>
In-Reply-To: <445661@nixpkgs.nixlore.dev>
References: <445661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445661/commits/f5ec4b277fd5f86bfcbcd91b47cce013e2f0bcf6
X-GitHub-Login: thanegill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apply suggestion from @uninsane

Co-authored-by: Colin <accounts.github@uninsane.org>
---
 .../panzi-json-logic/default.nix              | 33 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 35 insertions(+)
 create mode 100644 pkgs/development/python-modules/panzi-json-logic/default.nix

diff --git a/pkgs/development/python-modules/panzi-json-logic/default.nix b/pkgs/development/python-modules/panzi-json-logic/default.nix
new file mode 100644
index 000000000000..292c42f14a1d
--- /dev/null
+++ b/pkgs/development/python-modules/panzi-json-logic/default.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  unittestCheckHook,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "panzi-json-logic";
+  version = "1.0.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "panzi";
+    repo = "panzi-json-logic";
+    tag = "v${version}";
+    hash = "sha256-P34+7SckMtiCTZbdKsjztNam+/HWtcVQEnGPMoPBw3g=";
+  };
+
+  build-system = [ setuptools ];
+
+  nativeCheckInputs = [ unittestCheckHook ];
+
+  pythonImportsCheck = [ "json_logic" ];
+
+  meta = {
+    description = "Pure Python 3 JsonLogic and CertLogic implementation.";
+    homepage = "https://github.com/panzi/panzi-json-logic";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ thanegill ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9cf17237c5b1..84a5c26d774b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11407,6 +11407,8 @@ self: super: with self; {
 
   panphon = callPackage ../development/python-modules/panphon { };
 
+  panzi-json-logic = callPackage ../development/python-modules/panzi-json-logic { };
+
   paperbush = callPackage ../development/python-modules/paperbush { };
 
   papermill = callPackage ../development/python-modules/papermill { };
