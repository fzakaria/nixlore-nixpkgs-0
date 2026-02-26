From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.py-iam-expand: migrate to finalAttrs
Date: Thu, 26 Feb 2026 08:19:44 +0000
Message-ID: <494284.patch.09663bcc7270@nixpkgs.nixlore.dev>
In-Reply-To: <494284@nixpkgs.nixlore.dev>
References: <494284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494284/commits/09663bcc72704f7a24931e3ddc22be10d6cadf28
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/py-iam-expand/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/py-iam-expand/default.nix b/pkgs/development/python-modules/py-iam-expand/default.nix
index a10ed9f0b855..0a8d9c1087d8 100644
--- a/pkgs/development/python-modules/py-iam-expand/default.nix
+++ b/pkgs/development/python-modules/py-iam-expand/default.nix
@@ -7,7 +7,7 @@
   pytestCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "py-iam-expand";
   version = "0.3.0";
   pyproject = true;
@@ -15,7 +15,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "prowler-cloud";
     repo = "py-iam-expand";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-qe3eph3bvVy6Yql76e/OecHAXggp/KNLG1k0iWy4K1w=";
   };
 
@@ -30,8 +30,8 @@ buildPythonPackage rec {
   meta = {
     description = "Module to expand and deobfuscate AWS IAM actions";
     homepage = "https://github.com/prowler-cloud/py-iam-expand";
-    changelog = "https://github.com/prowler-cloud/py-iam-expand/releases/tag/${src.tag}";
+    changelog = "https://github.com/prowler-cloud/py-iam-expand/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ fab ];
   };
-}
+})
