From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pystatgrab: 0.7.2 -> 0.7.3
Date: Sun, 15 Nov 2026 10:27:14 +0000
Message-ID: <588538.patch.7cd019908bc1@nixpkgs.nixlore.dev>
In-Reply-To: <588538@nixpkgs.nixlore.dev>
References: <588538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588538/commits/7cd019908bc1567bf7811f137239c4d6cff47bdc
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pystatgrab/default.nix       | 17 +++++++++++------
 1 file changed, 11 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/pystatgrab/default.nix b/pkgs/development/python-modules/pystatgrab/default.nix
index e23cad5390dc..d998e0a3ea1f 100644
--- a/pkgs/development/python-modules/pystatgrab/default.nix
+++ b/pkgs/development/python-modules/pystatgrab/default.nix
@@ -10,18 +10,23 @@
   unittestCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "pystatgrab";
-  version = "0.7.2";
+  version = "0.7.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "libstatgrab";
     repo = "pystatgrab";
-    rev = "PYSTATGRAB_${lib.replaceStrings [ "." ] [ "_" ] version}";
-    hash = "sha256-0FDhkIK8jy3/SFmCzrl9l4RTeIKDjO0o5UoODx6Wnfs=";
+    rev = "PYSTATGRAB_${lib.replaceStrings [ "." ] [ "_" ] finalAttrs.version}";
+    hash = "sha256-B1PJFNhKJbRUfx0BqKeXQ29uCFaY/70N00gWCQ/22kI=";
   };
 
+  postPatch = ''
+    substituteInPlace setup.py \
+      --replace-fail 'version = os.getenv("PYSTATGRAB_VERSION", VERSION),' 'version = "${finalAttrs.version}",'
+  '';
+
   build-system = [ setuptools ];
 
   nativeBuildInputs = [
@@ -39,9 +44,9 @@ buildPythonPackage rec {
     description = "Python bindings for libstatgrab";
     homepage = "https://github.com/libstatgrab/pystatgrab";
     changelog = "https://github.com/libstatgrab/pystatgrab/blob/PYSTATGRAB_${
-      lib.replaceStrings [ "." ] [ "_" ] version
+      lib.replaceStrings [ "." ] [ "_" ] finalAttrs.version
     }/NEWS";
     license = lib.licenses.lgpl21Only;
     maintainers = with lib.maintainers; [ fab ];
   };
-}
+})
