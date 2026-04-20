From: "06kellyjac" <dev@j-k.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 30/31] python3Packages.extractcode-7z: 21.5.31 -> 1.0.1-unstable-2026-04-13
Date: Mon, 20 Apr 2026 18:54:40 +0000
Message-ID: <511832.patch.54ba484590ad@nixpkgs.nixlore.dev>
In-Reply-To: <511832@nixpkgs.nixlore.dev>
References: <511832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511832/commits/54ba484590ad5d58542ac0335a2c8c6195ddf266
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For some reason they've decided new tags will start from 1.0.0 rather than their
previous year based pattern.
---
 .../0001-extractcode-7z-nix-7z-dir.patch      | 17 +++++++++++++++
 .../python-modules/extractcode/7z.nix         | 21 +++++++++++--------
 2 files changed, 29 insertions(+), 9 deletions(-)
 create mode 100644 pkgs/development/python-modules/extractcode/0001-extractcode-7z-nix-7z-dir.patch

diff --git a/pkgs/development/python-modules/extractcode/0001-extractcode-7z-nix-7z-dir.patch b/pkgs/development/python-modules/extractcode/0001-extractcode-7z-nix-7z-dir.patch
new file mode 100644
index 000000000000..3a539900dd31
--- /dev/null
+++ b/pkgs/development/python-modules/extractcode/0001-extractcode-7z-nix-7z-dir.patch
@@ -0,0 +1,17 @@
+diff --git a/builtins/extractcode_7z_system_provided/src/extractcode_7z/__init__.py b/builtins/extractcode_7z_system_provided/src/extractcode_7z/__init__.py
+index 7d448b9..16a24a5 100755
+--- a/builtins/extractcode_7z_system_provided/src/extractcode_7z/__init__.py
++++ b/builtins/extractcode_7z_system_provided/src/extractcode_7z/__init__.py
+@@ -34,7 +34,11 @@ class SevenzipPaths(LocationProviderPlugin):
+         """
+         lib_dir = None
+         lib_7z = environ.get('EXTRACTCODE_7Z_PATH')
+-        if not lib_7z:
++        nix_7z_dir = None
++        if not lib_7z and nix_7z_dir:
++            lib_dir = nix_7z_dir
++            lib_7z = path.join(lib_dir, '7zz')
++        elif not lib_7z:
+             mainstream_system = platform.system().lower()
+ 
+             if mainstream_system == 'linux':
diff --git a/pkgs/development/python-modules/extractcode/7z.nix b/pkgs/development/python-modules/extractcode/7z.nix
index 6d1b99bc335e..8b4e6f80a96e 100644
--- a/pkgs/development/python-modules/extractcode/7z.nix
+++ b/pkgs/development/python-modules/extractcode/7z.nix
@@ -6,25 +6,28 @@
   _7zz,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage {
   pname = "extractcode-7z";
-  version = "21.5.31";
+  version = "1.0.1-unstable-2026-04-13";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "aboutcode-org";
     repo = "scancode-plugins";
-    tag = "v${version}";
-    hash = "sha256-nGgFjp1N1IM/Sm4xLJw5WiZncc369/LqNcwFJBS1EQs=";
+    rev = "9fcc50df36afdeb7b876eea4ec46fd2d2332772f";
+    hash = "sha256-uLWk3iclOkaEiaqXWu9oori2yq383xaQhJSf53ORpjU=";
   };
 
-  sourceRoot = "${src.name}/builtins/extractcode_7z-linux";
+  patches = [
+    ./0001-extractcode-7z-nix-7z-dir.patch
+  ];
 
   propagatedBuildInputs = [ plugincode ];
 
-  preBuild = ''
-    rm src/extractcode_7z/bin/7z{,.so}
-    ln -s ${_7zz}/bin/7zz src/extractcode_7z/bin/7z
+  preConfigure = ''
+    cd builtins/extractcode_7z_system_provided
+    substituteInPlace ./src/extractcode_7z/__init__.py \
+      --replace-fail "nix_7z_dir = None" "nix_7z_dir = '${_7zz}/bin'"
   '';
 
   # no tests
@@ -34,7 +37,7 @@ buildPythonPackage rec {
 
   meta = {
     description = "ScanCode Toolkit plugin to provide pre-built binary libraries and utilities and their locations";
-    homepage = "https://github.com/aboutcode-org/scancode-plugins/tree/main/builtins/extractcode_7z-linux";
+    homepage = "https://github.com/aboutcode-org/scancode-plugins/tree/main/builtins/extractcode_7z_system_provided";
     license = with lib.licenses; [
       asl20
       lgpl21
