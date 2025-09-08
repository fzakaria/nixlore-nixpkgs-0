From: =?utf-8?q?Jos=C3=A9_Romildo?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] texsurgery: init at 0.6.3
Date: Mon, 08 Sep 2025 02:11:53 +0000
Message-ID: <441091.patch.0efa842a7648@nixpkgs.nixlore.dev>
In-Reply-To: <441091@nixpkgs.nixlore.dev>
References: <441091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441091/commits/0efa842a7648dc80f6e743edc0f6c4989ff07fc5
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/texsurgery/package.nix | 39 ++++++++++++++++++++++++++
 1 file changed, 39 insertions(+)
 create mode 100644 pkgs/by-name/te/texsurgery/package.nix

diff --git a/pkgs/by-name/te/texsurgery/package.nix b/pkgs/by-name/te/texsurgery/package.nix
new file mode 100644
index 000000000000..98864e38271e
--- /dev/null
+++ b/pkgs/by-name/te/texsurgery/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  fetchPypi,
+  python3Packages,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "texsurgery";
+  version = "0.6.3";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-zoOeTRHcpDnXJ1QC7BIz9guzqL9Q7kmJ5VSGEyqanfY=";
+  };
+
+  build-system = with python3Packages; [
+    setuptools
+  ];
+
+  dependencies = with python3Packages; [
+    jupyter-client
+    pyparsing
+  ];
+
+  pythonImportsCheck = [
+    "texsurgery"
+    "texsurgery.texsurgery"
+    "texsurgery.command_line"
+  ];
+
+  meta = {
+    description = "Replace some commands and environments within a TeX document by evaluating code inside a jupyter kernel";
+    homepage = "https://pypi.org/project/texsurgery";
+    license = lib.licenses.mit;
+    mainProgram = "texsurgery";
+    maintainers = with lib.maintainers; [ romildo ];
+  };
+}
