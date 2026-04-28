From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] python3Packages.pysdl2: 0.9.17-unstable-2025-04-03 -> 0.9.17-unstable-2025-11-18
Date: Tue, 28 Apr 2026 14:41:38 +0000
Message-ID: <514437.patch.8f448975c144@nixpkgs.nixlore.dev>
In-Reply-To: <514437@nixpkgs.nixlore.dev>
References: <514437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514437/commits/8f448975c14464e13187f8487c50d86fc6c235ac
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pysdl2/default.nix           | 17 +++++++++--------
 1 file changed, 9 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/pysdl2/default.nix b/pkgs/development/python-modules/pysdl2/default.nix
index 66fb3a4664aa..d14b516513e2 100644
--- a/pkgs/development/python-modules/pysdl2/default.nix
+++ b/pkgs/development/python-modules/pysdl2/default.nix
@@ -19,18 +19,17 @@
   pytestCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "pysdl2";
-  version = "0.9.17-unstable-2025-04-03";
+  version = "0.9.17-unstable-2025-11-18";
   pyproject = true;
-
-  pythonImportsCheck = [ "sdl2" ];
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "py-sdl";
     repo = "py-sdl2";
-    rev = "6414ee1c5f4a6eb91b71f5f9e35d469eee395b9f";
-    hash = "sha256-E6Jpuin4bqDkvFTaZTsTNkNQJd2e5fuTf2oLsQ71uQ0=";
+    rev = "3d0672135fab3ca58e2f00c0a76b7b25cb818784";
+    hash = "sha256-SgorCWZmJk13LNlTmh5Aomik14PTZdWliU3GWtkTASE=";
   };
 
   patches = [
@@ -72,6 +71,8 @@ buildPythonPackage rec {
     PYTHONFAULTHANDLER = "1";
   };
 
+  pythonImportsCheck = [ "sdl2" ];
+
   nativeCheckInputs = [
     numpy
     pillow
@@ -91,10 +92,10 @@ buildPythonPackage rec {
   ];
 
   meta = {
-    changelog = "https://github.com/py-sdl/py-sdl2/compare/0.9.17..${src.rev}";
+    changelog = "https://github.com/py-sdl/py-sdl2/compare/0.9.17..${finalAttrs.src.rev}";
     description = "Wrapper around the SDL2 library and as such similar to the discontinued PySDL project";
     homepage = "https://github.com/py-sdl/py-sdl2";
     license = lib.licenses.publicDomain;
     maintainers = with lib.maintainers; [ pmiddend ];
   };
-}
+})
