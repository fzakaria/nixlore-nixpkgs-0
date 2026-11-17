From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] python3Packages.mergecal: use finalAttrs; add mainProgram
Date: Tue, 17 Nov 2026 14:51:21 +0000
Message-ID: <589544.patch.58267be062f9@nixpkgs.nixlore.dev>
In-Reply-To: <589544@nixpkgs.nixlore.dev>
References: <589544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589544/commits/58267be062f91f18971c6ddbfdaebb97acc84bcb
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

and description.
---
 pkgs/development/python-modules/mergecal/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/mergecal/default.nix b/pkgs/development/python-modules/mergecal/default.nix
index d46bdabeabea..d382c40afbbd 100644
--- a/pkgs/development/python-modules/mergecal/default.nix
+++ b/pkgs/development/python-modules/mergecal/default.nix
@@ -11,7 +11,7 @@
   pytest-cov-stub,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "mergecal";
   version = "0.6.1";
   pyproject = true;
@@ -19,7 +19,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "mergecal";
     repo = "python-mergecal";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-HWUZ9MJJMTqDzCJiqt/q7YXDM9Sp9i1qcdBxheZyfrg=";
   };
 
@@ -40,10 +40,12 @@ buildPythonPackage rec {
   pythonImportsCheck = [ "mergecal" ];
 
   meta = {
+    description = "Merge multiple iCalendar feeds into one";
     homepage = "https://mergecal.readthedocs.io/en/latest/";
-    changelog = "https://github.com/mergecal/python-mergecal/blob/${src.tag}/CHANGELOG.md";
+    changelog = "https://github.com/mergecal/python-mergecal/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    mainProgram = "mergecal";
     license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [ erictapen ];
     teams = with lib.teams; [ ngi ];
   };
-}
+})
