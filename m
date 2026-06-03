From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.auditok: convert to finalAttrs
Date: Wed, 03 Jun 2026 14:58:30 +0000
Message-ID: <527605.patch.6973eaacf861@nixpkgs.nixlore.dev>
In-Reply-To: <527605@nixpkgs.nixlore.dev>
References: <527605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527605/commits/6973eaacf861e956e0d6efbfd83359fa8fb5690e
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/auditok/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/auditok/default.nix b/pkgs/development/python-modules/auditok/default.nix
index 18bf213b42f6..6c14b827f766 100644
--- a/pkgs/development/python-modules/auditok/default.nix
+++ b/pkgs/development/python-modules/auditok/default.nix
@@ -10,13 +10,13 @@
   unittestCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "auditok";
   version = "0.1.5";
   pyproject = true;
 
   src = fetchPypi {
-    inherit version;
+    inherit (finalAttrs) version;
     pname = "auditok";
     hash = "sha256-HNsw9VLP7XEgs8E2X6p7ygDM47AwWxMYjptipknFig4=";
   };
@@ -47,8 +47,8 @@ buildPythonPackage rec {
     description = "Audio Activity Detection tool that can process online data as well as audio files";
     mainProgram = "auditok";
     homepage = "https://github.com/amsehili/auditok/";
-    changelog = "https://github.com/amsehili/auditok/blob/v${version}/CHANGELOG";
+    changelog = "https://github.com/amsehili/auditok/blob/v${finalAttrs.version}/CHANGELOG";
     license = lib.licenses.mit;
     maintainers = [ ];
   };
-}
+})
