From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.aiopyarr: use finalAttrs
Date: Sun, 31 May 2026 23:14:55 +0000
Message-ID: <526537.patch.46ccf790cd90@nixpkgs.nixlore.dev>
In-Reply-To: <526537@nixpkgs.nixlore.dev>
References: <526537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526537/commits/46ccf790cd9044bd277ff9f989a05394eb442499
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aiopyarr/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/aiopyarr/default.nix b/pkgs/development/python-modules/aiopyarr/default.nix
index 50e7ec06d51c..3d52f9d5d302 100644
--- a/pkgs/development/python-modules/aiopyarr/default.nix
+++ b/pkgs/development/python-modules/aiopyarr/default.nix
@@ -11,7 +11,7 @@
   setuptools,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "aiopyarr";
   version = "23.4.0";
   pyproject = true;
@@ -19,7 +19,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "tkdrob";
     repo = "aiopyarr";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-CzNB6ymvDTktiOGdcdCvWLVQ3mKmbdMpc/vezSXCpG4=";
   };
 
@@ -27,7 +27,7 @@ buildPythonPackage rec {
 
   postPatch = ''
     substituteInPlace setup.py \
-      --replace-fail 'version="master"' 'version="${version}"'
+      --replace-fail 'version="master"' 'version="${finalAttrs.version}"'
   '';
 
   dependencies = [
@@ -47,8 +47,8 @@ buildPythonPackage rec {
   meta = {
     description = "Python API client for Lidarr/Radarr/Readarr/Sonarr";
     homepage = "https://github.com/tkdrob/aiopyarr";
-    changelog = "https://github.com/tkdrob/aiopyarr/releases/tag/${version}";
+    changelog = "https://github.com/tkdrob/aiopyarr/releases/tag/${finalAttrs.version}";
     license = with lib.licenses; [ mit ];
     maintainers = with lib.maintainers; [ fab ];
   };
-}
+})
