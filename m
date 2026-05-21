From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.prowlpy: use finalAttrs
Date: Thu, 21 May 2026 15:28:39 +0000
Message-ID: <522692.patch.ff39afccf035@nixpkgs.nixlore.dev>
In-Reply-To: <522692@nixpkgs.nixlore.dev>
References: <522692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522692/commits/ff39afccf0358be9acb0d86c899499c829d83abc
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/prowlpy/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/prowlpy/default.nix b/pkgs/development/python-modules/prowlpy/default.nix
index 873431d3072e..f69da1bc04c0 100644
--- a/pkgs/development/python-modules/prowlpy/default.nix
+++ b/pkgs/development/python-modules/prowlpy/default.nix
@@ -14,7 +14,7 @@
   xmltodict,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "prowlpy";
   version = "2.0.1";
   pyproject = true;
@@ -22,7 +22,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "OMEGARAZER";
     repo = "prowlpy";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-92r1E/dsXLRzaLXQdahXAPCmSG4T1Ihh/eDFDG3GlmY=";
   };
 
@@ -48,7 +48,7 @@ buildPythonPackage rec {
     pytestCheckHook
     respx
   ]
-  ++ lib.concatAttrValues optional-dependencies;
+  ++ lib.concatAttrValues finalAttrs.passthru.optional-dependencies;
 
   preCheck = ''
     # Without this pyreqwest fails with
@@ -60,11 +60,11 @@ buildPythonPackage rec {
   pytestFlags = [ "-v" ];
 
   meta = {
-    changelog = "https://github.com/OMEGARAZER/prowlpy/blob/${src.tag}/CHANGELOG.md";
+    changelog = "https://github.com/OMEGARAZER/prowlpy/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     description = "Send push notifications to iPhones using the Prowl API";
     homepage = "https://github.com/OMEGARAZER/prowlpy";
     license = lib.licenses.gpl3Only;
     mainProgram = "prowlpy";
     maintainers = [ lib.maintainers.dotlambda ];
   };
-}
+})
