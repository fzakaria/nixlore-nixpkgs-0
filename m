From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nvpy: use python3Packages directly
Date: Sat, 08 Aug 2026 19:48:17 +0000
Message-ID: <550578.patch.c8f9230169bf@nixpkgs.nixlore.dev>
In-Reply-To: <550578@nixpkgs.nixlore.dev>
References: <550578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550578/commits/c8f9230169bfe74b36549dcf516ee425931bb526
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nv/nvpy/package.nix | 9 +++------
 1 file changed, 3 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/nv/nvpy/package.nix b/pkgs/by-name/nv/nvpy/package.nix
index 1ac918a6c52b..bc4017d85ea9 100644
--- a/pkgs/by-name/nv/nvpy/package.nix
+++ b/pkgs/by-name/nv/nvpy/package.nix
@@ -4,10 +4,7 @@
   python3Packages,
 }:
 
-let
-  pythonPackages = python3Packages;
-in
-pythonPackages.buildPythonApplication (finalAttrs: {
+python3Packages.buildPythonApplication (finalAttrs: {
   pname = "nvpy";
   version = "2.3.1";
   pyproject = true;
@@ -19,9 +16,9 @@ pythonPackages.buildPythonApplication (finalAttrs: {
     sha256 = "sha256-guNdLu/bCk89o5M3gQU7J0W4h7eZdLHM0FG5IAPLE7c=";
   };
 
-  build-system = with pythonPackages; [ setuptools ];
+  build-system = with python3Packages; [ setuptools ];
 
-  dependencies = with pythonPackages; [
+  dependencies = with python3Packages; [
     markdown
     docutils
     simplenote
