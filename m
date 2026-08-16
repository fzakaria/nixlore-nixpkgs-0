From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.developer-disk-image: use finalAttrs
Date: Sun, 16 Aug 2026 16:30:03 +0000
Message-ID: <553369.patch.4967734b199d@nixpkgs.nixlore.dev>
In-Reply-To: <553369@nixpkgs.nixlore.dev>
References: <553369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553369/commits/4967734b199d92fdd177bb24e44cdf556af3881f
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/developer-disk-image/default.nix       | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/developer-disk-image/default.nix b/pkgs/development/python-modules/developer-disk-image/default.nix
index 754b09b3ff71..431939b240d4 100644
--- a/pkgs/development/python-modules/developer-disk-image/default.nix
+++ b/pkgs/development/python-modules/developer-disk-image/default.nix
@@ -8,7 +8,7 @@
   setuptools-scm,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "developer-disk-image";
   version = "0.3.0";
   pyproject = true;
@@ -16,7 +16,7 @@ buildPythonPackage rec {
   # GitHub archive is way too large
   src = fetchPypi {
     pname = "developer_disk_image";
-    inherit version;
+    inherit (finalAttrs) version;
     hash = "sha256-H7mEHcxc+B5pe24KnBSQnAWcGJPWdbODmKkcCMt7qLw=";
   };
 
@@ -35,11 +35,11 @@ buildPythonPackage rec {
   doCheck = false;
 
   meta = {
-    changelog = "https://github.com/doronz88/DeveloperDiskImage/releases/tag/v${version}";
+    changelog = "https://github.com/doronz88/DeveloperDiskImage/releases/tag/v${finalAttrs.version}";
     description = "Download DeveloperDiskImage ans Personalized images from GitHub";
     homepage = "https://github.com/doronz88/DeveloperDiskImage";
     license = lib.licenses.gpl3Plus;
     mainProgram = "developer_disk_image";
     maintainers = [ lib.maintainers.dotlambda ];
   };
-}
+})
