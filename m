From: =?utf-8?q?Marijan_Petri=C4=8Devi=C4=87?= <marijan.petricevic94@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] python3Packages.botocore: 1.42.31 -> 1.43.56
Date: Wed, 29 Jul 2026 22:54:11 +0000
Message-ID: <547241.patch.4b2180227895@nixpkgs.nixlore.dev>
In-Reply-To: <547241@nixpkgs.nixlore.dev>
References: <547241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547241/commits/4b21802278956cb6c394c55c1fec37bdcd0357dd
X-GitHub-Login: marijanp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/botocore/default.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/botocore/default.nix b/pkgs/development/python-modules/botocore/default.nix
index 706731f2dcf4..df449675e9a3 100644
--- a/pkgs/development/python-modules/botocore/default.nix
+++ b/pkgs/development/python-modules/botocore/default.nix
@@ -18,16 +18,16 @@
   pytestCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "botocore";
-  version = "1.42.31"; # N.B: if you change this, change boto3 and awscli to a matching version
+  version = "1.43.56"; # N.B: if you change this, change boto3 and awscli to a matching version
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "boto";
     repo = "botocore";
-    tag = version;
-    hash = "sha256-avuv1uXKMeSr3SL+BI9XW8tDCQM/dlXFn590di3S03k=";
+    tag = finalAttrs.version;
+    hash = "sha256-Z0KbNZ9Kyl70vyKVLWT46bHaE5e/k0LKDvGQRLf+pXY=";
   };
 
   postPatch = ''
@@ -66,8 +66,8 @@ buildPythonPackage rec {
   meta = {
     description = "Low-level interface to a growing number of Amazon Web Services";
     homepage = "https://github.com/boto/botocore";
-    changelog = "https://github.com/boto/botocore/blob/${src.tag}/CHANGELOG.rst";
+    changelog = "https://github.com/boto/botocore/blob/${finalAttrs.src.tag}/CHANGELOG.rst";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ anthonyroussel ];
   };
-}
+})
