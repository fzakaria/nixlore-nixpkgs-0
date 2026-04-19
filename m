From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.photutils: migrate to finalAttrs
Date: Sun, 19 Apr 2026 10:39:03 +0000
Message-ID: <511354.patch.0b4a5505c7b6@nixpkgs.nixlore.dev>
In-Reply-To: <511354@nixpkgs.nixlore.dev>
References: <511354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511354/commits/0b4a5505c7b6ec110ec7288d7439e62ebd60e180
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/photutils/default.nix | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/photutils/default.nix b/pkgs/development/python-modules/photutils/default.nix
index cac5da8657e8..e0331e247265 100644
--- a/pkgs/development/python-modules/photutils/default.nix
+++ b/pkgs/development/python-modules/photutils/default.nix
@@ -17,10 +17,9 @@
   setuptools,
   shapely,
   tqdm,
-  wheel,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "photutils";
   version = "3.0.0";
   pyproject = true;
@@ -28,14 +27,13 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "astropy";
     repo = "photutils";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-jfmC3pAQa/PrdEUa7QSYGW5zWzX43ghYCpmgRYup/Ks=";
   };
 
   build-system = [
     setuptools
     setuptools-scm
-    wheel
   ];
 
   nativeBuildInputs = [
@@ -71,8 +69,8 @@ buildPythonPackage rec {
   meta = {
     description = "Astropy package for source detection and photometry";
     homepage = "https://github.com/astropy/photutils";
-    changelog = "https://github.com/astropy/photutils/blob/${version}/CHANGES.rst";
+    changelog = "https://github.com/astropy/photutils/blob/${finalAttrs.src.tag}/CHANGES.rst";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ fab ];
   };
-}
+})
