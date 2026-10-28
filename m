From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.aioimaplib: use finalAttrs
Date: Wed, 28 Oct 2026 04:53:48 +0000
Message-ID: <579925.patch.9a713f3efb0a@nixpkgs.nixlore.dev>
In-Reply-To: <579925@nixpkgs.nixlore.dev>
References: <579925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579925/commits/9a713f3efb0a45f5dcfa9e91bd94eef37a2bfa36
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aioimaplib/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/aioimaplib/default.nix b/pkgs/development/python-modules/aioimaplib/default.nix
index a2e805812b6b..cb5774ea2c3a 100644
--- a/pkgs/development/python-modules/aioimaplib/default.nix
+++ b/pkgs/development/python-modules/aioimaplib/default.nix
@@ -12,7 +12,7 @@
   pytz,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "aioimaplib";
   version = "2.0.3";
   pyproject = true;
@@ -20,7 +20,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "iroco-co";
     repo = "aioimaplib";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-amEY44mW5EFDMTwfC7+ut28CeWTdEEMzZ/aX3k+IF7g=";
   };
 
@@ -61,8 +61,8 @@ buildPythonPackage rec {
   meta = {
     description = "Python asyncio IMAP4rev1 client library";
     homepage = "https://github.com/iroco-co/aioimaplib";
-    changelog = "https://github.com/iroco-co/aioimaplib/blob/${src.tag}/CHANGES.rst";
+    changelog = "https://github.com/iroco-co/aioimaplib/blob/${finalAttrs.src.tag}/CHANGES.rst";
     license = lib.licenses.gpl3Plus;
     maintainers = [ lib.maintainers.dotlambda ];
   };
-}
+})
