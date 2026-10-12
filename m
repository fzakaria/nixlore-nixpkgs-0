From: "Letgamer" <alexstephan005@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] python3Packages.cxxheaderparser: 1.9.2 -> 2.2.0
Date: Mon, 12 Oct 2026 09:56:30 +0000
Message-ID: <573135.patch.b97d390c0490@nixpkgs.nixlore.dev>
In-Reply-To: <573135@nixpkgs.nixlore.dev>
References: <573135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573135/commits/b97d390c04909047823ebb6e82be7afd4e31d0e0
X-GitHub-Login: Letgamer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/cxxheaderparser/default.nix     | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/cxxheaderparser/default.nix b/pkgs/development/python-modules/cxxheaderparser/default.nix
index f75361131a64..55deda6f12e8 100644
--- a/pkgs/development/python-modules/cxxheaderparser/default.nix
+++ b/pkgs/development/python-modules/cxxheaderparser/default.nix
@@ -8,21 +8,21 @@
   pytestCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "cxxheaderparser";
-  version = "1.9.2";
+  version = "2.2.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "robotpy";
     repo = "cxxheaderparser";
-    tag = version;
-    hash = "sha256-IOruSQoBw/uREnFSx09BIAavt7xM4AWW19cOgLGr/Hw=";
+    tag = finalAttrs.version;
+    hash = "sha256-N21KZNROHFhg6ulJQyob38pFHbLssJIlbe2scr6LT0w=";
   };
 
   postPatch = ''
     # version.py is generated based on latest git tag
-    echo "__version__ = '${version}'" > cxxheaderparser/version.py
+    echo "__version__ = '${finalAttrs.version}'" > cxxheaderparser/version.py
   '';
 
   build-system = [
@@ -39,9 +39,9 @@ buildPythonPackage rec {
   meta = {
     description = "Modern pure Python C++ header parser";
     homepage = "https://github.com/robotpy/cxxheaderparser";
-    changelog = "https://github.com/robotpy/cxxheaderparser/releases/tag/${src.tag}";
+    changelog = "https://github.com/robotpy/cxxheaderparser/releases/tag/${finalAttrs.version}";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ nim65s ];
     platforms = lib.platforms.unix;
   };
-}
+})
