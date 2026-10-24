From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] python3Packages.confight: migrate to finalAttrs
Date: Sat, 24 Oct 2026 10:06:57 +0000
Message-ID: <578250.patch.e72171b39d9b@nixpkgs.nixlore.dev>
In-Reply-To: <578250@nixpkgs.nixlore.dev>
References: <578250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578250/commits/e72171b39d9b0156292199ad363c85bd7ec704b1
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/confight/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/confight/default.nix b/pkgs/development/python-modules/confight/default.nix
index 98f5031a9db6..875424f73b2f 100644
--- a/pkgs/development/python-modules/confight/default.nix
+++ b/pkgs/development/python-modules/confight/default.nix
@@ -8,7 +8,7 @@
   toml,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "confight";
   version = "2.0";
   pyproject = true;
@@ -16,7 +16,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "Avature";
     repo = "confight";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-3tsTVCtnFk9qNv3oGg96OKoRIke0Q//pW3iZAdh1g4s=";
   };
 
@@ -44,9 +44,9 @@ buildPythonPackage rec {
   meta = {
     description = "Python context manager for managing pid files";
     homepage = "https://github.com/Avature/confight";
-    changelog = "https://github.com/Avature/confight/releases/tag/${version}";
+    changelog = "https://github.com/Avature/confight/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ mkg20001 ];
     mainProgram = "confight";
   };
-}
+})
