From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.authres: convert to finalAttrs
Date: Wed, 03 Jun 2026 15:00:18 +0000
Message-ID: <527608.patch.598aaa21e931@nixpkgs.nixlore.dev>
In-Reply-To: <527608@nixpkgs.nixlore.dev>
References: <527608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527608/commits/598aaa21e93111f1fbc1018c9f8839f89f22de69
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/authres/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/authres/default.nix b/pkgs/development/python-modules/authres/default.nix
index 3d5268a70499..6d396cc4d99f 100644
--- a/pkgs/development/python-modules/authres/default.nix
+++ b/pkgs/development/python-modules/authres/default.nix
@@ -6,13 +6,13 @@
   setuptools,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "authres";
   version = "1.2.0";
   pyproject = true;
 
   src = fetchPypi {
-    inherit pname version;
+    inherit (finalAttrs) pname version;
     sha256 = "1dr5zpqnb54h4f5ax8334l1dcp8j9083d7v4vdi1xqkwmnavklck";
   };
 
@@ -33,4 +33,4 @@ buildPythonPackage rec {
     homepage = "https://launchpad.net/authentication-results-python";
     license = lib.licenses.bsd3;
   };
-}
+})
