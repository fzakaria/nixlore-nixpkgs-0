From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 033/100] python3Packages.fast-colorthief: init at 0.0.5
Date: Mon, 22 Dec 2025 03:01:06 +0000
Message-ID: <473151.patch.54c31ace253c@nixpkgs.nixlore.dev>
In-Reply-To: <473151@nixpkgs.nixlore.dev>
References: <473151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473151/commits/54c31ace253ce0521ddcc532a33af69750ecc027
X-GitHub-Login: jakubrpawlowski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 512a6f652c98b785f9a82782ab1c51b52ddf053b)
---
 .../fast-colorthief/default.nix               | 56 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 58 insertions(+)
 create mode 100644 pkgs/development/python-modules/fast-colorthief/default.nix

diff --git a/pkgs/development/python-modules/fast-colorthief/default.nix b/pkgs/development/python-modules/fast-colorthief/default.nix
new file mode 100644
index 000000000000..4568b8d66b91
--- /dev/null
+++ b/pkgs/development/python-modules/fast-colorthief/default.nix
@@ -0,0 +1,56 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  setuptools,
+  cmake,
+  nix-update-script,
+
+  numpy,
+  pillow,
+}:
+
+buildPythonPackage rec {
+  pname = "fast-colorthief";
+  version = "0.0.5";
+  pyproject = true;
+
+  # No tags on github
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-yUO1vnOt2NPyldPjFMn0jbhVX8zHcKsJ2IFVugYBZa4=";
+  };
+
+  postPatch = ''
+    substituteInPlace CMakeLists.txt --replace-fail \
+      "cmake_minimum_required(VERSION 2.8.12)" \
+      "cmake_minimum_required(VERSION 3.10)"
+    substituteInPlace pybind11/CMakeLists.txt --replace-fail \
+      "cmake_minimum_required(VERSION 3.4)" \
+      "cmake_minimum_required(VERSION 3.10)"
+  '';
+
+  build-system = [
+    setuptools
+    cmake
+  ];
+
+  dependencies = [
+    pillow
+    numpy
+  ];
+
+  # return to project root to locate pyproject.toml for build
+  preBuild = "cd ..";
+
+  pythonImportsCheck = [ "fast_colorthief" ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Selection of most dominant colors in image using Modified Median Cut Quantization";
+    homepage = "https://github.com/bedapisl/fast-colorthief";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ moraxyc ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f97b1ea9192f..e10a1bf1ccdc 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5146,6 +5146,8 @@ self: super: with self; {
 
   fast-array-utils = callPackage ../development/python-modules/fast-array-utils { };
 
+  fast-colorthief = callPackage ../development/python-modules/fast-colorthief { };
+
   fast-histogram = callPackage ../development/python-modules/fast-histogram { };
 
   fast-query-parsers = callPackage ../development/python-modules/fast-query-parsers { };
