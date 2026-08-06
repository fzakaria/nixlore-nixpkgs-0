From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.sslib: modernize
Date: Thu, 06 Aug 2026 15:37:44 +0000
Message-ID: <549912.patch.870ec2acbaa2@nixpkgs.nixlore.dev>
In-Reply-To: <549912@nixpkgs.nixlore.dev>
References: <549912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549912/commits/870ec2acbaa2319b019d8104efe063524e31079d
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/sslib/default.nix | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/sslib/default.nix b/pkgs/development/python-modules/sslib/default.nix
index 0b0740a0a6d5..a38a31a4a2cd 100644
--- a/pkgs/development/python-modules/sslib/default.nix
+++ b/pkgs/development/python-modules/sslib/default.nix
@@ -6,15 +6,18 @@
   isPy3k,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "sslib";
   version = "0.2.0";
   pyproject = true;
+
+  __structuredAttrs = true;
+
   disabled = !isPy3k;
 
   src = fetchPypi {
-    inherit pname version;
-    sha256 = "0b5zrjkvx4klmv57pzhcmvbkdlyn745mn02k7hp811hvjrhbz417";
+    inherit (finalAttrs) pname version;
+    hash = "sha256-J5C/YJYbhoAuPFMAWws51tM2164M/nvKrnSSvqfMvyw=";
   };
 
   build-system = [ setuptools ];
@@ -22,10 +25,12 @@ buildPythonPackage rec {
   # No tests available
   doCheck = false;
 
+  pythonImportsCheck = [ "sslib" ];
+
   meta = {
     homepage = "https://github.com/jqueiroz/python-sslib";
     description = "Python3 library for sharing secrets";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ jqueiroz ];
   };
-}
+})
