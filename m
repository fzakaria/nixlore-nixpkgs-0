From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/11] python3Packages.bloodyad: cleanup
Date: Sun, 02 Nov 2025 20:56:57 +0000
Message-ID: <457902.patch.cc8fbf8b6a91@nixpkgs.nixlore.dev>
In-Reply-To: <457902@nixpkgs.nixlore.dev>
References: <457902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457902/commits/cc8fbf8b6a91426f542c761b155c9268ab5238cb
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/bloodyad/default.nix       | 26 ++++++++++---------
 1 file changed, 14 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/bloodyad/default.nix b/pkgs/development/python-modules/bloodyad/default.nix
index ff63a21d90ca..1b068439ba19 100644
--- a/pkgs/development/python-modules/bloodyad/default.nix
+++ b/pkgs/development/python-modules/bloodyad/default.nix
@@ -1,18 +1,22 @@
 {
   lib,
-  asn1crypto,
   buildPythonPackage,
-  certipy,
-  cryptography,
-  dnspython,
   fetchFromGitHub,
+
+  # build-system
   hatchling,
+
+  # dependencies
+  asn1crypto,
+  cryptography,
+  dnspython,
   kerbad,
   badldap,
-  pyasn1,
-  pytestCheckHook,
-  pythonOlder,
   winacl,
+
+  # test
+  certipy,
+  pytestCheckHook,
 }:
 
 buildPythonPackage rec {
@@ -20,8 +24,6 @@ buildPythonPackage rec {
   version = "2.1.21";
   pyproject = true;
 
-  disabled = pythonOlder "3.8";
-
   src = fetchFromGitHub {
     owner = "CravateRouge";
     repo = "bloodyAD";
@@ -65,11 +67,11 @@ buildPythonPackage rec {
     "test_certificate_authentications"
   ];
 
-  meta = with lib; {
+  meta = {
     description = "Module for Active Directory Privilege Escalations";
     homepage = "https://github.com/CravateRouge/bloodyAD";
     changelog = "https://github.com/CravateRouge/bloodyAD/releases/tag/${src.tag}";
-    license = licenses.mit;
-    maintainers = with maintainers; [ fab ];
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fab ];
   };
 }
