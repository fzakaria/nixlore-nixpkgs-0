From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.webexpythonsdk: migrate to finalAttrs
Date: Tue, 18 Aug 2026 22:21:19 +0000
Message-ID: <554089.patch.30cbfe648e8e@nixpkgs.nixlore.dev>
In-Reply-To: <554089@nixpkgs.nixlore.dev>
References: <554089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554089/commits/30cbfe648e8e2a845efd4c08b9f7b6ff7af28c3e
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/webexpythonsdk/default.nix         | 11 ++++-------
 1 file changed, 4 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/webexpythonsdk/default.nix b/pkgs/development/python-modules/webexpythonsdk/default.nix
index 07c661188159..5246fce64424 100644
--- a/pkgs/development/python-modules/webexpythonsdk/default.nix
+++ b/pkgs/development/python-modules/webexpythonsdk/default.nix
@@ -3,24 +3,21 @@
   buildPythonPackage,
   fetchFromGitHub,
   pyjwt,
-  pythonOlder,
   requests,
   requests-toolbelt,
   poetry-core,
   poetry-dynamic-versioning,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "webexpythonsdk";
   version = "2.0.6";
   pyproject = true;
 
-  disabled = pythonOlder "3.12";
-
   src = fetchFromGitHub {
     owner = "WebexCommunity";
     repo = "WebexPythonSDK";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-2yyGR5gCJVRsEnoPAr8tkMeG19vTfATl/ybuMydnplU=";
   };
 
@@ -43,8 +40,8 @@ buildPythonPackage rec {
   meta = {
     description = "Python module for Webex Teams APIs";
     homepage = "https://github.com/WebexCommunity/WebexPythonSDK";
-    changelog = "https://github.com/WebexCommunity/WebexPythonSDK/releases/tag/${src.tag}";
+    changelog = "https://github.com/WebexCommunity/WebexPythonSDK/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
   };
-}
+})
