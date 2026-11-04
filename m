From: "Nima Kalantar" <nima.kalantar@focusrite.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.plotext_6: init at 6.1.0
Date: Wed, 04 Nov 2026 00:14:29 +0000
Message-ID: <582912.patch.e59e63aeb487@nixpkgs.nixlore.dev>
In-Reply-To: <582912@nixpkgs.nixlore.dev>
References: <582912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582912/commits/e59e63aeb4878e653790a61ff9bb2c6f1d6cb32a
X-GitHub-Login: nimakalantar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: pi (deepseek-v4.1-flash)
---
 pkgs/development/python-modules/plotext/6.nix | 41 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 43 insertions(+)
 create mode 100644 pkgs/development/python-modules/plotext/6.nix

diff --git a/pkgs/development/python-modules/plotext/6.nix b/pkgs/development/python-modules/plotext/6.nix
new file mode 100644
index 000000000000..76a94dd9acd5
--- /dev/null
+++ b/pkgs/development/python-modules/plotext/6.nix
@@ -0,0 +1,41 @@
+{
+  buildPythonPackage,
+  fetchFromGitHub,
+  lib,
+  setuptools,
+  stdenv,
+}:
+
+# 6.x reworks the API around figure objects and drops the module-level global
+# state that `textual-plotext` (and therefore `fumis`) still relies on, so it is
+# kept out of the default `plotext` attribute until that is resolved upstream.
+buildPythonPackage rec {
+  pname = "plotext";
+  version = "6.1.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "piccolomo";
+    repo = "plotext";
+    tag = version;
+    hash = "sha256-K8OSufoYsQmjeBDtpxtYuNGipWF1FM53EoGNolsgVmQ=";
+  };
+
+  build-system = [ setuptools ];
+
+  # `build_cpp.py` compiles the drawing kernel with plain `g++`, and the result
+  # links against libstdc++.
+  buildInputs = [ stdenv.cc.cc.lib ];
+
+  doCheck = false;
+
+  pythonImportsCheck = [ "plotext" ];
+
+  meta = {
+    description = "Plotting directly in the terminal";
+    mainProgram = "plotext";
+    homepage = "https://github.com/piccolomo/plotext";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ samuela ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c7cbc8a3dd18..9b3e07173c42 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13886,6 +13886,8 @@ self: super: with self; {
 
   plotext = callPackage ../development/python-modules/plotext { };
 
+  plotext_6 = callPackage ../development/python-modules/plotext/6.nix { };
+
   plotille = callPackage ../development/python-modules/plotille { };
 
   plotly = callPackage ../development/python-modules/plotly { };
