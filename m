From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.datastar-py: init at 1.0.0
Date: Sat, 02 May 2026 04:45:29 +0000
Message-ID: <515743.patch.4718fb4a8e43@nixpkgs.nixlore.dev>
In-Reply-To: <515743@nixpkgs.nixlore.dev>
References: <515743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515743/commits/4718fb4a8e438231e00fe83b8d689230bf2cd8b3
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/datastar-py/default.nix    | 40 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 42 insertions(+)
 create mode 100644 pkgs/development/python-modules/datastar-py/default.nix

diff --git a/pkgs/development/python-modules/datastar-py/default.nix b/pkgs/development/python-modules/datastar-py/default.nix
new file mode 100644
index 000000000000..64e1d6648e37
--- /dev/null
+++ b/pkgs/development/python-modules/datastar-py/default.nix
@@ -0,0 +1,40 @@
+{
+  buildPythonPackage,
+  fetchFromGitHub,
+  hatchling,
+  lib,
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "datastar-py";
+  version = "1.0.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "starfederation";
+    repo = "datastar-python";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-79pdSzHwkF8JX3rF5PIEvx//rKRvX3H1B2382Wfbm9U=";
+  };
+
+  build-system = [ hatchling ];
+
+  pythonImportsCheck = [ "datastar_py" ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  # tests were only added after 1.0.0
+  # TODO enable after update
+  doCheck = false;
+
+  meta = {
+    changelog = "https://github.com/starfederation/datastar-python/releases/tag/${finalAttrs.src.tag}";
+    description = "Helper functions and classes for the Datastar library";
+    homepage = "https://github.com/starfederation/datastar-python";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.dotlambda ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index aff8d37062ab..9277d2c8ec76 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3650,6 +3650,8 @@ self: super: with self; {
 
   datasketch = callPackage ../development/python-modules/datasketch { };
 
+  datastar-py = callPackage ../development/python-modules/datastar-py { };
+
   datauri = callPackage ../development/python-modules/datauri { };
 
   datefinder = callPackage ../development/python-modules/datefinder { };
