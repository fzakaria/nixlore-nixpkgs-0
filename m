From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pymedio: drop
Date: Wed, 12 Aug 2026 08:09:49 +0000
Message-ID: <551778.patch.c37755ab3e43@nixpkgs.nixlore.dev>
In-Reply-To: <551778@nixpkgs.nixlore.dev>
References: <551778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551778/commits/c37755ab3e43a95f37ebcfb6618f28f5d477a8cb
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 19f63a1dfca6f931e794cbdf39791adefc3e7fe1)
---
 .../python-modules/pymedio/default.nix        | 44 -------------------
 .../rocm-modules/release-attrPaths.json       |  1 -
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 4 files changed, 1 insertion(+), 47 deletions(-)
 delete mode 100644 pkgs/development/python-modules/pymedio/default.nix

diff --git a/pkgs/development/python-modules/pymedio/default.nix b/pkgs/development/python-modules/pymedio/default.nix
deleted file mode 100644
index aa43b5c31311..000000000000
--- a/pkgs/development/python-modules/pymedio/default.nix
+++ /dev/null
@@ -1,44 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  pytestCheckHook,
-  cryptography,
-  nibabel,
-  numpy,
-  pydicom,
-  simpleitk,
-}:
-
-buildPythonPackage rec {
-  pname = "pymedio";
-  version = "0.2.14";
-  format = "setuptools";
-
-  src = fetchFromGitHub {
-    owner = "jcreinhold";
-    repo = "pymedio";
-    tag = "v${version}";
-    hash = "sha256-x3CHoWASDrUoCXfj73NF+0Y/3Mb31dK2Lh+o4OD9ryk=";
-  };
-
-  propagatedBuildInputs = [ numpy ];
-
-  nativeCheckInputs = [
-    pytestCheckHook
-    cryptography
-    nibabel
-    pydicom
-    simpleitk
-  ];
-
-  pythonImportsCheck = [ "pymedio" ];
-
-  meta = {
-    description = "Read medical image files into Numpy arrays";
-    homepage = "https://github.com/jcreinhold/pymedio";
-    changelog = "https://github.com/jcreinhold/pymedio/blob/v${version}/HISTORY.rst";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ bcdarwin ];
-  };
-}
diff --git a/pkgs/development/rocm-modules/release-attrPaths.json b/pkgs/development/rocm-modules/release-attrPaths.json
index dfa15e06096a..83f64cfabe67 100644
--- a/pkgs/development/rocm-modules/release-attrPaths.json
+++ b/pkgs/development/rocm-modules/release-attrPaths.json
@@ -453,7 +453,6 @@
     "python3Packages.pylance",
     "python3Packages.pymanopt",
     "python3Packages.pymc",
-    "python3Packages.pymedio",
     "python3Packages.pymoo",
     "python3Packages.pyotb",
     "python3Packages.pypasser",
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 23f4d4c8d726..0121b7106e4f 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -432,6 +432,7 @@ mapAliases {
   pyliblo = throw "pyliblo is unmaintained upstream and was removed from nixpkgs. Please use pyliblo3 instead"; # added 2025-06-23
   pylit = throw "'pylit' has been removed as it was broken and unmaintained upstream"; # Added 2025-11-29
   pymc3 = throw "'pymc3' has been renamed to/replaced by 'pymc'"; # Converted to throw 2025-10-29
+  pymedio = throw "pymedio was removed, as it is archived since 2025 in upstream. The modules 'dicom-numpy' and 'simpleitk' can be used as alternatives."; # added 2026-09-11
   pymelcloud = throw "'pymelcloud' has been renamed to/replaced by 'python-melcloud'"; # Converted to throw 2025-10-29
   PyMVGLive = throw "'PyMVGLive' has been renamed to/replaced by 'pymvglive'"; # Converted to throw 2025-10-29
   pymyq = throw "'pymyq' has been renamed to/replaced by 'python-myq'"; # Converted to throw 2025-10-29
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d9c591a5212e..854bd9f27d40 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14484,8 +14484,6 @@ self: super: with self; {
 
   pymediaroom = callPackage ../development/python-modules/pymediaroom { };
 
-  pymedio = callPackage ../development/python-modules/pymedio { };
-
   pymee = callPackage ../development/python-modules/pymee { };
 
   pymeeus = callPackage ../development/python-modules/pymeeus { };
