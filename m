From: "Stzx" <silence.m@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.gbinder-python: 1.1.2 -> 1.3.0
Date: Thu, 01 Jan 2026 03:58:26 +0000
Message-ID: <475786.patch.b5870597f947@nixpkgs.nixlore.dev>
In-Reply-To: <475786@nixpkgs.nixlore.dev>
References: <475786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475786/commits/b5870597f9476b2813bd267b5ea50b7c9af8600c
X-GitHub-Login: Stzx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/gbinder-python/default.nix       | 13 ++++++-------
 1 file changed, 6 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/gbinder-python/default.nix b/pkgs/development/python-modules/gbinder-python/default.nix
index d63c86c78f6d..9ede6d2c28fa 100644
--- a/pkgs/development/python-modules/gbinder-python/default.nix
+++ b/pkgs/development/python-modules/gbinder-python/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage rec {
   pname = "gbinder-python";
-  version = "1.1.2";
+  version = "1.3.0";
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "erfanoabdi";
+    owner = "waydroid";
     repo = "gbinder-python";
     tag = version;
-    hash = "sha256-up1EDuR05a7TlCErd2BXkp01oqi6hEskt7xVxsJqquM=";
+    hash = "sha256-z0hMAvwB+uttPcP+in+C3o1ujhFSiDXKktOajnsXhPI=";
   };
 
   build-system = [
@@ -34,14 +34,13 @@ buildPythonPackage rec {
   postPatch = ''
     # Fix pkg-config name for cross-compilation
     substituteInPlace setup.py \
-      --replace-fail "pkg-config" "$PKG_CONFIG" \
-      --replace-fail "USE_CYTHON = False" "USE_CYTHON = True"
+      --replace-fail "pkg-config" "$PKG_CONFIG"
   '';
 
   meta = {
     description = "Python bindings for libgbinder";
-    homepage = "https://github.com/erfanoabdi/gbinder-python";
-    license = lib.licenses.gpl3;
+    homepage = "https://github.com/waydroid/gbinder-python";
+    license = lib.licenses.gpl3Plus;
     platforms = lib.platforms.linux;
     maintainers = [ ];
   };
