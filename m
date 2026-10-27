From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aiointercept: 0.1.12 -> 1.0.0
Date: Tue, 27 Oct 2026 00:41:25 +0000
Message-ID: <579462.patch.91dbcc6a9e4b@nixpkgs.nixlore.dev>
In-Reply-To: <579462@nixpkgs.nixlore.dev>
References: <579462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579462/commits/91dbcc6a9e4bf7619bbb3052d5f7c7a7459146b0
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Polandia94/aiointercept/compare/v0.1.12...v.1.0.0

Changelog: https://github.com/Polandia94/aiointercept/blob/v.1.0.0/CHANGELOG.md
---
 .../python-modules/aiointercept/default.nix            | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/aiointercept/default.nix b/pkgs/development/python-modules/aiointercept/default.nix
index ea706617a05c..e6e5a4353e4a 100644
--- a/pkgs/development/python-modules/aiointercept/default.nix
+++ b/pkgs/development/python-modules/aiointercept/default.nix
@@ -4,23 +4,25 @@
   ddt,
   fetchFromGitHub,
   hatchling,
+  httpx,
   lib,
   multidict,
   pytest-asyncio,
   pytestCheckHook,
+  requests,
   yarl,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "aiointercept";
-  version = "0.1.12";
+  version = "1.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Polandia94";
     repo = "aiointercept";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-siO1Oey2Qu4pFpOZpQFjtNvZa9muo96OOaMeZwaBx1I=";
+    tag = "v.${finalAttrs.version}";
+    hash = "sha256-yDCWoMIWj0H9Zmac0WYZTzM28ooBC9dEKAKKkb4LSDs=";
   };
 
   build-system = [ hatchling ];
@@ -38,8 +40,10 @@ buildPythonPackage (finalAttrs: {
 
   nativeCheckInputs = [
     ddt
+    httpx
     pytest-asyncio
     pytestCheckHook
+    requests
   ];
 
   disabledTests = [
