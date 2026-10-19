From: "Martin Joerg" <martin.joerg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.pyorc: modernize
Date: Mon, 19 Oct 2026 09:37:32 +0000
Message-ID: <575918.patch.9f9025fdfa26@nixpkgs.nixlore.dev>
In-Reply-To: <575918@nixpkgs.nixlore.dev>
References: <575918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575918/commits/9f9025fdfa26f17acfda58f231a5fb7761650ba6
X-GitHub-Login: mjoerg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyorc/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/pyorc/default.nix b/pkgs/development/python-modules/pyorc/default.nix
index 2b3235b07ae9..61c08a7f6269 100644
--- a/pkgs/development/python-modules/pyorc/default.nix
+++ b/pkgs/development/python-modules/pyorc/default.nix
@@ -10,7 +10,7 @@
   pkgs,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "pyorc";
   version = "0.12.0";
   pyproject = true;
@@ -18,7 +18,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "noirello";
     repo = "pyorc";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-3vplqS05MEjCoSxVanqa3lBk6N11jZEkccTDbIZZ8aY=";
   };
 
@@ -64,10 +64,10 @@ buildPythonPackage rec {
   ];
 
   meta = {
-    changelog = "https://github.com/noirello/pyorc/blob/v${version}/CHANGELOG.rst";
+    changelog = "https://github.com/noirello/pyorc/blob/${finalAttrs.src.rev}/CHANGELOG.rst";
     description = "Python module for Apache ORC file format";
     homepage = "https://github.com/noirello/pyorc";
     license = lib.licenses.asl20;
     maintainers = [ ];
   };
-}
+})
