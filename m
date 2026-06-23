From: "Stefan Haan" <stefan@kikeriki.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.matplot2tikz: init at 0.5.4
Date: Tue, 23 Jun 2026 11:01:51 +0000
Message-ID: <534544.patch.bbdeef04bedd@nixpkgs.nixlore.dev>
In-Reply-To: <534544@nixpkgs.nixlore.dev>
References: <534544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534544/commits/bbdeef04beddf0a745e72e4f406279db8a1c5313
X-GitHub-Login: haansn08
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Yohann Boniface <edhyjox@gmail.com>
---
 .../python-modules/matplot2tikz/default.nix   | 61 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 63 insertions(+)
 create mode 100644 pkgs/development/python-modules/matplot2tikz/default.nix

diff --git a/pkgs/development/python-modules/matplot2tikz/default.nix b/pkgs/development/python-modules/matplot2tikz/default.nix
new file mode 100644
index 000000000000..5524021c55d7
--- /dev/null
+++ b/pkgs/development/python-modules/matplot2tikz/default.nix
@@ -0,0 +1,61 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  setuptools-scm,
+
+  matplotlib,
+  numpy,
+  pillow,
+  webcolors,
+  typing-extensions,
+
+  pytestCheckHook,
+  pytest-cov-stub,
+  astropy,
+  pandas,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "matplot2tikz";
+  version = "0.5.4";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "ErwindeGelder";
+    repo = "matplot2tikz";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-pILvB0E61zMT7rrxQqDlz49Dk/nDkb7ytH09A0cExzQ=";
+  };
+
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
+
+  dependencies = [
+    matplotlib
+    numpy
+    pillow
+    webcolors
+    typing-extensions
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-cov-stub
+    astropy
+    pandas
+  ];
+
+  pythonImportsCheck = [ "matplot2tikz" ];
+
+  meta = {
+    description = "Convert matplotlib figures into TikZ/PGFPlots";
+    homepage = "https://github.com/ErwindeGelder/matplot2tikz";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.haansn08 ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 094ddce8cfab..bbfca804af98 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9772,6 +9772,8 @@ self: super: with self; {
 
   mathutils = callPackage ../development/python-modules/mathutils { };
 
+  matplot2tikz = callPackage ../development/python-modules/matplot2tikz { };
+
   matplotlib = callPackage ../development/python-modules/matplotlib {
     stdenv = if stdenv.hostPlatform.isDarwin then pkgs.clangStdenv else pkgs.stdenv;
   };
