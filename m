From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.bloodyad: modernize
Date: Sun, 01 Feb 2026 01:28:58 +0000
Message-ID: <485798.patch.fe1ccb3a7462@nixpkgs.nixlore.dev>
In-Reply-To: <485798@nixpkgs.nixlore.dev>
References: <485798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485798/commits/fe1ccb3a7462c501cc6b157277ffc597a795bc94
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/bloodyad/default.nix       | 24 +++++++------------
 1 file changed, 9 insertions(+), 15 deletions(-)

diff --git a/pkgs/development/python-modules/bloodyad/default.nix b/pkgs/development/python-modules/bloodyad/default.nix
index c0791511934e..2232b5013bcf 100644
--- a/pkgs/development/python-modules/bloodyad/default.nix
+++ b/pkgs/development/python-modules/bloodyad/default.nix
@@ -1,26 +1,20 @@
 {
   lib,
   stdenv,
-  buildPythonPackage,
-  fetchFromGitHub,
-
-  # build-system
-  hatchling,
-
-  # dependencies
   asn1crypto,
   badldap,
+  buildPythonPackage,
+  certipy,
   cryptography,
   dnspython,
+  fetchFromGitHub,
+  hatchling,
   kerbad,
-  winacl,
-
-  # test
-  certipy,
   pytestCheckHook,
+  winacl,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "bloodyad";
   version = "2.5.4";
   pyproject = true;
@@ -28,7 +22,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "CravateRouge";
     repo = "bloodyAD";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-6ZSJTupjVhvyU9G/eePJiXk16w9HwpsOFwdwTSLb7tU=";
   };
 
@@ -87,8 +81,8 @@ buildPythonPackage rec {
   meta = {
     description = "Module for Active Directory Privilege Escalations";
     homepage = "https://github.com/CravateRouge/bloodyAD";
-    changelog = "https://github.com/CravateRouge/bloodyAD/releases/tag/${src.tag}";
+    changelog = "https://github.com/CravateRouge/bloodyAD/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
   };
-}
+})
