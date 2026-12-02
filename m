From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.bonsai: use finalAttrs
Date: Wed, 02 Dec 2026 17:45:39 +0000
Message-ID: <596725.patch.a5de25d06a28@nixpkgs.nixlore.dev>
In-Reply-To: <596725@nixpkgs.nixlore.dev>
References: <596725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596725/commits/a5de25d06a28bc73a93a79aa008c17c232a3774d
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/bonsai/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/bonsai/default.nix b/pkgs/development/python-modules/bonsai/default.nix
index 216d3b665cb0..ba94eb8452a9 100644
--- a/pkgs/development/python-modules/bonsai/default.nix
+++ b/pkgs/development/python-modules/bonsai/default.nix
@@ -11,7 +11,7 @@
   pytestCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "bonsai";
   version = "1.6.0";
   pyproject = true;
@@ -19,7 +19,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "noirello";
     repo = "bonsai";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-FaHzdMa62lP6PBN1R29kDfypAaGqwlioJAFRSTiBq+0=";
   };
 
@@ -56,10 +56,10 @@ buildPythonPackage rec {
   pythonImportsCheck = [ "bonsai" ];
 
   meta = {
-    changelog = "https://github.com/noirello/bonsai/blob/${src.tag}/CHANGELOG.rst";
+    changelog = "https://github.com/noirello/bonsai/blob/${finalAttrs.src.tag}/CHANGELOG.rst";
     description = "Python 3 module for accessing LDAP directory servers";
     homepage = "https://github.com/noirello/bonsai";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ dotlambda ];
   };
-}
+})
