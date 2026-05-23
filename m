From: "SandaruKasa" <sandarukasa@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 024/100] python3Packages.unicurses: modernize and migrate to pyproject
Date: Sat, 23 May 2026 23:01:01 +0000
Message-ID: <523480.patch.c4f962bd1d67@nixpkgs.nixlore.dev>
In-Reply-To: <523480@nixpkgs.nixlore.dev>
References: <523480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523480/commits/c4f962bd1d672acf8c9aa22ddb7391cd5b484ac5
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/unicurses/default.nix           | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/unicurses/default.nix b/pkgs/development/python-modules/unicurses/default.nix
index 0e1a767d42d6..261e219ced90 100644
--- a/pkgs/development/python-modules/unicurses/default.nix
+++ b/pkgs/development/python-modules/unicurses/default.nix
@@ -4,20 +4,23 @@
   fetchPypi,
   ncurses,
   x256,
+  setuptools,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "unicurses";
   version = "3.1.2";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchPypi {
-    inherit version;
+    inherit (finalAttrs) version;
     pname = "Uni-Curses";
     hash = "sha256-M4mjdmy2NSf5KiTVYznPy86bVgZB5u1vDi6GIH1Frc4=";
   };
 
-  propagatedBuildInputs = [ x256 ];
+  build-system = [ setuptools ];
+
+  dependencies = [ x256 ];
 
   # Necessary because ctypes.util.find_library does not find the ncurses libraries
   postPatch = ''
@@ -31,7 +34,8 @@ buildPythonPackage rec {
   meta = {
     description = "Unified Curses Wrapper for Python";
     homepage = "https://github.com/unicurses/unicurses";
+    changelog = "https://github.com/unicurses/unicurses/blob/v.${finalAttrs.version}/changelog.md";
     license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [ michaelBelsanti ];
   };
-}
+})
