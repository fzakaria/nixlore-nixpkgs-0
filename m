From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.zcc-helper: 3.8 -> 3.8.1
Date: Sun, 25 Oct 2026 16:43:54 +0000
Message-ID: <578886.patch.d6e25931922d@nixpkgs.nixlore.dev>
In-Reply-To: <578886@nixpkgs.nixlore.dev>
References: <578886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578886/commits/d6e25931922d49202db89ae4791683a09e884941
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://bitbucket.org/mark_hannon/zcc/branches/compare/3.8.1%0Drelease_3.8

Changelog: https://bitbucket.org/mark_hannon/zcc/src/release_3.8.1/CHANGELOG.md
---
 .../python-modules/zcc-helper/default.nix            | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/zcc-helper/default.nix b/pkgs/development/python-modules/zcc-helper/default.nix
index 7785d2e66e25..99851f540043 100644
--- a/pkgs/development/python-modules/zcc-helper/default.nix
+++ b/pkgs/development/python-modules/zcc-helper/default.nix
@@ -6,16 +6,16 @@
   setuptools,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "zcc-helper";
-  version = "3.8";
+  version = "3.8.1";
   pyproject = true;
 
   src = fetchFromBitbucket {
     owner = "mark_hannon";
     repo = "zcc";
-    rev = "release_${version}";
-    hash = "sha256-8jbDhlYIgmC0U6w9UY6PGvCnSDFiC/uBib08fikeabk=";
+    tag = "release_${finalAttrs.version}";
+    hash = "sha256-2CuzM8QjT0oMpxyd8XFx67Q0Ms0VbcnZSpgaCQr0Tn4=";
   };
 
   build-system = [ setuptools ];
@@ -27,10 +27,10 @@ buildPythonPackage rec {
   ];
 
   meta = {
-    changelog = "https://bitbucket.org/mark_hannon/zcc/src/${src.rev}/CHANGELOG.md";
+    changelog = "https://bitbucket.org/mark_hannon/zcc/src/${finalAttrs.src.tag}/CHANGELOG.md";
     description = "ZIMI ZCC helper module";
     homepage = "https://bitbucket.org/mark_hannon/zcc";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ dotlambda ];
   };
-}
+})
