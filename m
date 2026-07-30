From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pymedio: drop
Date: Thu, 30 Jul 2026 07:43:50 +0000
Message-ID: <547338.patch.19f63a1dfca6@nixpkgs.nixlore.dev>
In-Reply-To: <547338@nixpkgs.nixlore.dev>
References: <547338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547338/commits/19f63a1dfca6f931e794cbdf39791adefc3e7fe1
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
index 4b0111764e46..6ad6ced6ff34 100644
--- a/pkgs/development/rocm-modules/release-attrPaths.json
+++ b/pkgs/development/rocm-modules/release-attrPaths.json
@@ -452,7 +452,6 @@
     "python3Packages.pylance",
     "python3Packages.pymanopt",
     "python3Packages.pymc",
-    "python3Packages.pymedio",
     "python3Packages.pymoo",
     "python3Packages.pyotb",
     "python3Packages.pypasser",
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index c850c453464e..fa22d3f1ed3a 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -497,6 +497,7 @@ mapAliases {
   pyliblo = throw "pyliblo is unmaintained upstream and was removed from nixpkgs. Please use pyliblo3 instead"; # added 2025-06-23
   pylit = throw "'pylit' has been removed as it was broken and unmaintained upstream"; # Added 2025-11-29
   pymc3 = throw "'pymc3' has been renamed to/replaced by 'pymc'"; # Converted to throw 2025-10-29
+  pymedio = throw "pymedio was removed, as it is archived since 2025 in upstream. The modules 'dicom-numpy' and 'simpleitk' can be used as alternatives."; # added 2026-09-11
   pymelcloud = throw "'pymelcloud' has been renamed to/replaced by 'python-melcloud'"; # Converted to throw 2025-10-29
   pymsteams = throw "'pymsteams' was removed because API used was discontinued"; # Added 2026-06-04
   pymvglive = throw "'pymvglive' has been removed because it was unmaintained upstream and non-functional due to API changes"; # added 2026-06-10
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5752ba8a10eb..5922ed5a46fb 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -15041,8 +15041,6 @@ self: super: with self; {
 
   pymediaroom = callPackage ../development/python-modules/pymediaroom { };
 
-  pymedio = callPackage ../development/python-modules/pymedio { };
-
   pymee = callPackage ../development/python-modules/pymee { };
 
   pymeeus = callPackage ../development/python-modules/pymeeus { };
