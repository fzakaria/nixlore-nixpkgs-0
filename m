From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.hightime: use finalAttrs
Date: Thu, 22 Jan 2026 23:28:47 +0000
Message-ID: <482849.patch.e890ddcb4ebe@nixpkgs.nixlore.dev>
In-Reply-To: <482849@nixpkgs.nixlore.dev>
References: <482849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482849/commits/e890ddcb4ebef7887a853537a4a3265d86451403
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/hightime/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/hightime/default.nix b/pkgs/development/python-modules/hightime/default.nix
index 2016abb3199d..560d7708e84f 100644
--- a/pkgs/development/python-modules/hightime/default.nix
+++ b/pkgs/development/python-modules/hightime/default.nix
@@ -7,7 +7,7 @@
   pytest-cov-stub,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "hightime";
   version = "1.0.0";
   pyproject = true;
@@ -15,7 +15,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "ni";
     repo = "hightime";
-    rev = "v${version}";
+    rev = "v${finalAttrs.version}";
     hash = "sha256-5WEr2tOxQap+otV8DCdIi3MkfHol4TU4qZXf4u2EQhY=";
   };
 
@@ -36,10 +36,10 @@ buildPythonPackage rec {
   pythonImportsCheck = [ "hightime" ];
 
   meta = {
-    changelog = "https://github.com/ni/hightime/releases/tag/v${version}";
+    changelog = "https://github.com/ni/hightime/releases/tag/v${finalAttrs.version}";
     description = "Hightime Python API";
     homepage = "https://github.com/ni/hightime";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fsagbuya ];
   };
-}
+})
