From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.swcgeom: modernize
Date: Sun, 12 Jul 2026 20:26:37 +0000
Message-ID: <541185.patch.446396e2daf9@nixpkgs.nixlore.dev>
In-Reply-To: <541185@nixpkgs.nixlore.dev>
References: <541185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541185/commits/446396e2daf975a44bddced4b29a347e1149a134
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/swcgeom/default.nix | 14 ++++++--------
 1 file changed, 6 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/swcgeom/default.nix b/pkgs/development/python-modules/swcgeom/default.nix
index a03d97b2838f..623e67674787 100644
--- a/pkgs/development/python-modules/swcgeom/default.nix
+++ b/pkgs/development/python-modules/swcgeom/default.nix
@@ -25,18 +25,16 @@
   pytestCheckHook,
 }:
 
-let
-  version = "0.21.5";
-in
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "swcgeom";
-  inherit version;
+  version = "0.21.5";
   pyproject = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "yzx9";
     repo = "swcgeom";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-QLo2tfoQFuoKee/e/t5l3bUwOtobV57Od9UvAze78FE=";
   };
 
@@ -88,8 +86,8 @@ buildPythonPackage rec {
   meta = {
     description = "Neuron geometry library for swc format";
     homepage = "https://github.com/yzx9/swcgeom";
-    changelog = "https://github.com/yzx9/swcgeom/blob/${src.tag}/CHANGELOG.md";
+    changelog = "https://github.com/yzx9/swcgeom/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ yzx9 ];
   };
-}
+})
