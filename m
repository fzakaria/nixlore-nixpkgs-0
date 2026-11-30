From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.frigidaire: 1.0.2 -> 1.1.0
Date: Mon, 30 Nov 2026 08:58:52 +0000
Message-ID: <595472.patch.fffea286ecdc@nixpkgs.nixlore.dev>
In-Reply-To: <595472@nixpkgs.nixlore.dev>
References: <595472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595472/commits/fffea286ecdc59eabbec8d0b7561cccd2a6e0dc3
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/bm1549/frigidaire/releases/tag/1.1.0
---
 pkgs/development/python-modules/frigidaire/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/frigidaire/default.nix b/pkgs/development/python-modules/frigidaire/default.nix
index d8337a847dc5..67c6d6e5629f 100644
--- a/pkgs/development/python-modules/frigidaire/default.nix
+++ b/pkgs/development/python-modules/frigidaire/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  pytest-asyncio,
   pytestCheckHook,
   requests,
   responses,
@@ -10,14 +11,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "frigidaire";
-  version = "1.0.2";
+  version = "1.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "bm1549";
     repo = "frigidaire";
     tag = finalAttrs.version;
-    hash = "sha256-CDFbMHKITkayYSAIQneMmC9bnBpkocxqDa8iULAON7w=";
+    hash = "sha256-j1DjONs7zq3fVb7zNXw+NrSSO8ehVnwVBV4pxzmxSsI=";
   };
 
   postPatch = ''
@@ -30,6 +31,7 @@ buildPythonPackage (finalAttrs: {
   dependencies = [ requests ];
 
   nativeCheckInputs = [
+    pytest-asyncio
     pytestCheckHook
     responses
   ];
