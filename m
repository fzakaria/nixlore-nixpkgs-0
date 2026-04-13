From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] python3Packages.tunit: init at 1.7.2
Date: Mon, 13 Apr 2026 00:27:00 +0000
Message-ID: <509421.patch.d5067b0ccb62@nixpkgs.nixlore.dev>
In-Reply-To: <509421@nixpkgs.nixlore.dev>
References: <509421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509421/commits/d5067b0ccb628bc020e2e11d69ff558626d8f35a
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/tunit/default.nix          | 47 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 49 insertions(+)
 create mode 100644 pkgs/development/python-modules/tunit/default.nix

diff --git a/pkgs/development/python-modules/tunit/default.nix b/pkgs/development/python-modules/tunit/default.nix
new file mode 100644
index 000000000000..b57774181956
--- /dev/null
+++ b/pkgs/development/python-modules/tunit/default.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromBitbucket,
+  json-handler-registry,
+  pytestCheckHook,
+  pyyaml,
+  setuptools,
+  types-pyyaml,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "tunit";
+  version = "1.7.2";
+  pyproject = true;
+
+  src = fetchFromBitbucket {
+    owner = "massultidev";
+    repo = "tunit";
+    tag = finalAttrs.version;
+    hash = "sha256-S1YEpXQcjQ7gcJPUv4Eo32ypGFkinMjr/x4P/pFMipg=";
+  };
+
+  build-system = [ setuptools ];
+
+  optional-dependencies = {
+    json = [ json-handler-registry ];
+    yaml = [
+      pyyaml
+      types-pyyaml
+    ];
+  };
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ]
+  ++ lib.flatten (builtins.attrValues finalAttrs.passthru.optional-dependencies);
+
+  pythonImportsCheck = [ "tunit" ];
+
+  meta = {
+    description = "Module for time unit types";
+    homepage = "https://bitbucket.org/massultidev/tunit";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 2659c6281b80..758ca1db74b2 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -19854,6 +19854,8 @@ self: super: with self; {
 
   tunigo = callPackage ../development/python-modules/tunigo { };
 
+  tunit = callPackage ../development/python-modules/tunit { };
+
   turnt = callPackage ../development/python-modules/turnt { };
 
   turrishw = callPackage ../development/python-modules/turrishw { };
