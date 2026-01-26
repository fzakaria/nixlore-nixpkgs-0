From: "Anders Kaseorg" <andersk@mit.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.textual-plotext: init at 1.0.1
Date: Mon, 26 Jan 2026 00:48:43 +0000
Message-ID: <483827.patch.9a5b491bc0cb@nixpkgs.nixlore.dev>
In-Reply-To: <483827@nixpkgs.nixlore.dev>
References: <483827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483827/commits/9a5b491bc0cb401bcc2e5112e947c6f84f5188aa
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anders Kaseorg <andersk@mit.edu>
---
 .../textual-plotext/default.nix               | 38 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/development/python-modules/textual-plotext/default.nix

diff --git a/pkgs/development/python-modules/textual-plotext/default.nix b/pkgs/development/python-modules/textual-plotext/default.nix
new file mode 100644
index 000000000000..98c2d82fee32
--- /dev/null
+++ b/pkgs/development/python-modules/textual-plotext/default.nix
@@ -0,0 +1,38 @@
+{
+  buildPythonPackage,
+  fetchPypi,
+  lib,
+  plotext,
+  poetry-core,
+  textual,
+}:
+
+buildPythonPackage rec {
+  pname = "textual-plotext";
+  version = "1.0.1";
+  pyproject = true;
+
+  # GitHub is missing tags: https://github.com/Textualize/textual-plotext/issues/18
+  src = fetchPypi {
+    pname = "textual_plotext";
+    inherit version;
+    hash = "sha256-g29TozFnVmCeGUEpo1wodWOOeVjCYfVB4KeU98mAEb4=";
+  };
+
+  build-system = [ poetry-core ];
+
+  dependencies = [
+    plotext
+    textual
+  ];
+
+  pythonImportsCheck = [ "textual_plotext" ];
+
+  meta = {
+    description = "Textual widget wrapper for the Plotext plotting library";
+    homepage = "https://github.com/Textualize/textual-plotext";
+    changelog = "https://github.com/Textualize/textual-plotext/blob/main/ChangeLog.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ andersk ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 2af888ba5d1d..2b9d02e94766 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -18916,6 +18916,8 @@ self: super: with self; {
 
   textual-image = callPackage ../development/python-modules/textual-image { };
 
+  textual-plotext = callPackage ../development/python-modules/textual-plotext { };
+
   textual-serve = callPackage ../development/python-modules/textual-serve { };
 
   textual-slider = callPackage ../development/python-modules/textual-slider { };
