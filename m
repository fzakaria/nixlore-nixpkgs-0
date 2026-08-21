From: "Zane van Iperen" <zane@zanevaniperen.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.expression: init at 5.6.0
Date: Fri, 21 Aug 2026 11:33:14 +0000
Message-ID: <555030.patch.9b2f9eaca218@nixpkgs.nixlore.dev>
In-Reply-To: <555030@nixpkgs.nixlore.dev>
References: <555030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555030/commits/9b2f9eaca2181e992d26ffdc41f7bed141488a7c
X-GitHub-Login: vs49688
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/expression/default.nix     | 39 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 41 insertions(+)
 create mode 100644 pkgs/development/python-modules/expression/default.nix

diff --git a/pkgs/development/python-modules/expression/default.nix b/pkgs/development/python-modules/expression/default.nix
new file mode 100644
index 000000000000..f20aa388e2b9
--- /dev/null
+++ b/pkgs/development/python-modules/expression/default.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  typing-extensions,
+  poetry-core,
+  pydantic,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "expression";
+  version = "5.6.0";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit (finalAttrs) pname version;
+    sha256 = "sha256-RU9v4Tg0cZSkPH+HjZWO/puEucx3DkYgEMelLhgFgGU=";
+  };
+
+  build-system = [ poetry-core ];
+
+  dependencies = [ typing-extensions ];
+
+  optional-dependencies = {
+    pydantic = [ pydantic ];
+  };
+
+  pythonImportsCheck = [
+    "expression"
+  ];
+
+  meta = {
+    description = "Functional programming for Python";
+    homepage = "https://github.com/dbrattli/Expression";
+    changelog = "https://github.com/dbrattli/Expression/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ happysalada ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 33c1ef2ce8ae..5d46354018cc 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5729,6 +5729,8 @@ self: super: with self; {
 
   explorerscript = callPackage ../development/python-modules/explorerscript { };
 
+  expression = callPackage ../development/python-modules/expression { };
+
   exrex = callPackage ../development/python-modules/exrex { };
 
   extension-helpers = callPackage ../development/python-modules/extension-helpers { };
