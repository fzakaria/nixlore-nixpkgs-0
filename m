From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.mail-parser: 4.8.0 -> 4.10.0
Date: Sat, 07 Nov 2026 17:43:22 +0000
Message-ID: <584600.patch.f2eff9d874e4@nixpkgs.nixlore.dev>
In-Reply-To: <584600@nixpkgs.nixlore.dev>
References: <584600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584600/commits/f2eff9d874e44cafd5698d197118e4558a5c3e05
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/SpamScope/mail-parser/releases/tag/4.10.0
---
 .../python-modules/mail-parser/default.nix            | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/mail-parser/default.nix b/pkgs/development/python-modules/mail-parser/default.nix
index 9d2ecfafafdc..e92bed28dedc 100644
--- a/pkgs/development/python-modules/mail-parser/default.nix
+++ b/pkgs/development/python-modules/mail-parser/default.nix
@@ -5,6 +5,7 @@
   extract-msg,
   fetchFromGitHub,
   hatchling,
+  pyprojectVersionPatchHook,
   pytest-cov-stub,
   pytest-mock,
   pytestCheckHook,
@@ -12,7 +13,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "mail-parser";
-  version = "4.8.0";
+  version = "4.10.0";
   pyproject = true;
 
   src = fetchFromGitHub {
@@ -24,6 +25,8 @@ buildPythonPackage (finalAttrs: {
 
   build-system = [ hatchling ];
 
+  nativeBuildInputs = [ pyprojectVersionPatchHook ];
+
   optional-dependencies = {
     outlook = [ extract-msg ];
   };
@@ -47,11 +50,11 @@ buildPythonPackage (finalAttrs: {
   '';
 
   meta = {
-    changelog = "https://github.com/SpamScope/mail-parser/releases/tag/${finalAttrs.src.tag}";
-    description = "Mail parser for python 2 and 3";
-    mainProgram = "mail-parser";
+    description = "Mail parser";
     homepage = "https://github.com/SpamScope/mail-parser";
+    changelog = "https://github.com/SpamScope/mail-parser/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ psyanticy ];
+    mainProgram = "mail-parser";
   };
 })
