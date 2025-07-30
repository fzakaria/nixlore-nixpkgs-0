From: "Anthony Rodriguez" <anthony@nezia.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ast-grep-py: init at 0.39.2
Date: Wed, 30 Jul 2025 23:44:32 +0000
Message-ID: <429708.patch.58ca74af3549@nixpkgs.nixlore.dev>
In-Reply-To: <429708@nixpkgs.nixlore.dev>
References: <429708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429708/commits/58ca74af35495367ad70d7f4816e9a4cad7d7db2
X-GitHub-Login: nezia1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/ast-grep-py/default.nix    | 43 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 45 insertions(+)
 create mode 100644 pkgs/development/python-modules/ast-grep-py/default.nix

diff --git a/pkgs/development/python-modules/ast-grep-py/default.nix b/pkgs/development/python-modules/ast-grep-py/default.nix
new file mode 100644
index 000000000000..e42eb3e754fc
--- /dev/null
+++ b/pkgs/development/python-modules/ast-grep-py/default.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  ast-grep,
+  buildPythonPackage,
+  rustPlatform,
+  pytestCheckHook,
+  nix-update-script,
+}:
+buildPythonPackage {
+  inherit (ast-grep) version src cargoDeps;
+  pname = "ast-grep-py";
+  pyproject = true;
+
+  buildAndTestSubdir = "crates/pyo3";
+
+  nativeBuildInputs = with rustPlatform; [
+    cargoSetupHook
+    maturinBuildHook
+  ];
+
+  prePatch = ''
+    substituteInPlace ./crates/pyo3/tests/test_register_lang.py \
+      --replace-fail '../..' ${ast-grep.src}
+  '';
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  pythonImportsCheck = [ "ast_grep_py" ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    inherit (ast-grep.meta)
+      description
+      homepage
+      changelog
+      license
+      ;
+    maintainers = with lib.maintainers; [
+      nezia
+    ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 8bdc1f41af74..e0f228191a78 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -971,6 +971,8 @@ self: super: with self; {
 
   asserts = callPackage ../development/python-modules/asserts { };
 
+  ast-grep-py = callPackage ../development/python-modules/ast-grep-py { };
+
   asterisk-mbox = callPackage ../development/python-modules/asterisk-mbox { };
 
   asteroid-filterbanks = callPackage ../development/python-modules/asteroid-filterbanks { };
