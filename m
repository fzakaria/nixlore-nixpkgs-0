From: "Peter Lehmann" <xgwq@xnee.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] python3Packages.confu: init at 1.9.0
Date: Sat, 20 Sep 2025 14:44:22 +0000
Message-ID: <444659.patch.cb33153cbad5@nixpkgs.nixlore.dev>
In-Reply-To: <444659@nixpkgs.nixlore.dev>
References: <444659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444659/commits/cb33153cbad56a25a796aaf15a33a54746f49c38
X-GitHub-Login: peterablehmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/confu/default.nix          | 44 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 46 insertions(+)
 create mode 100644 pkgs/development/python-modules/confu/default.nix

diff --git a/pkgs/development/python-modules/confu/default.nix b/pkgs/development/python-modules/confu/default.nix
new file mode 100644
index 000000000000..cd8d16f4a567
--- /dev/null
+++ b/pkgs/development/python-modules/confu/default.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  python,
+  fetchPypi,
+}:
+
+python.pkgs.buildPythonPackage rec {
+  pname = "confu";
+  version = "1.9.0";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-vJIdLPFOzL/8oTHnUUmF1dMgGHVlr+cxyHo2fSnNK4c=";
+  };
+
+  build-system = [
+    python.pkgs.poetry-core
+  ];
+
+  dependencies = with python.pkgs; [
+    munge
+  ];
+
+  optional-dependencies = with python.pkgs; {
+    docs = [
+      markdown-include
+      mkdocs
+      pymdgen
+    ];
+  };
+
+  pythonImportsCheck = [
+    "confu"
+  ];
+
+  meta = {
+    description = "Configuration file validation and generation";
+    homepage = "https://pypi.org/project/confu/";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ xgwq ];
+    mainProgram = "confu";
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index be96b0c51686..262377f45b1a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2951,6 +2951,8 @@ self: super: with self; {
 
   confluent-kafka = callPackage ../development/python-modules/confluent-kafka { };
 
+  confu = callPackage ../development/python-modules/confu { };
+
   confusable-homoglyphs = callPackage ../development/python-modules/confusable-homoglyphs { };
 
   confuse = callPackage ../development/python-modules/confuse { };
