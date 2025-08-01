From: "Luca Mandrelli" <luca.mandrelli@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python3Packages.batch-tamarin: init at 0.2.5
Date: Fri, 01 Aug 2025 10:58:29 +0000
Message-ID: <430083.patch.d7e95c3ef24f@nixpkgs.nixlore.dev>
In-Reply-To: <430083@nixpkgs.nixlore.dev>
References: <430083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430083/commits/d7e95c3ef24f3e481025b3368c40f80a7e72442f
X-GitHub-Login: lmandrelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/batch-tamarin/default.nix  | 60 +++++++++++++++++++
 1 file changed, 60 insertions(+)
 create mode 100644 pkgs/development/python-modules/batch-tamarin/default.nix

diff --git a/pkgs/development/python-modules/batch-tamarin/default.nix b/pkgs/development/python-modules/batch-tamarin/default.nix
new file mode 100644
index 000000000000..f423aa89b87c
--- /dev/null
+++ b/pkgs/development/python-modules/batch-tamarin/default.nix
@@ -0,0 +1,60 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  pythonOlder,
+  typer,
+  pydantic,
+  psutil,
+  tree-sitter,
+  py-tree-sitter-spthy,
+  diskcache,
+  jinja2,
+  graphviz,
+}:
+
+buildPythonPackage rec {
+  pname = "batch-tamarin";
+  version = "0.2.5";
+  pyproject = true;
+
+  disabled = pythonOlder "3.9";
+
+  src = fetchFromGitHub {
+    owner = "tamarin-prover";
+    repo = "batch-tamarin";
+    tag = "v${version}";
+    hash = "sha256-vf4h/Zefac87C24rlSy7xnUH0rkrE+xNb8pBgAP6daU=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    typer
+    pydantic
+    psutil
+    tree-sitter
+    py-tree-sitter-spthy
+    diskcache
+    jinja2
+    graphviz
+  ];
+
+  # Tests require Tamarin Prover to be installed
+  doCheck = false;
+  
+  # pythonImportsCheck disabled because package creates cache directory during import
+  # which is not allowed in Nix sandbox
+  pythonImportsCheck = [ ];
+
+  meta = {
+    description = "Python wrapper for Tamarin Prover with JSON configuration";
+    homepage = "https://github.com/tamarin-prover/batch-tamarin";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ ];
+    mainProgram = "batch-tamarin";
+  };
+}
\ No newline at end of file
