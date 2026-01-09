From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.http-message-signatures: modernize
Date: Fri, 09 Jan 2026 03:37:59 +0000
Message-ID: <478281.patch.8c03ad530720@nixpkgs.nixlore.dev>
In-Reply-To: <478281@nixpkgs.nixlore.dev>
References: <478281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478281/commits/8c03ad530720bc7ec80c3c89e7b31d54e670d570
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../http-message-signatures/default.nix           | 15 +++++++--------
 1 file changed, 7 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/http-message-signatures/default.nix b/pkgs/development/python-modules/http-message-signatures/default.nix
index 3df833046169..13b18a5a0e25 100644
--- a/pkgs/development/python-modules/http-message-signatures/default.nix
+++ b/pkgs/development/python-modules/http-message-signatures/default.nix
@@ -3,13 +3,13 @@
   buildPythonPackage,
   cryptography,
   fetchFromGitHub,
-  pytestCheckHook,
-  hatchling,
   hatch-vcs,
+  hatchling,
+  pytestCheckHook,
   requests,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "http-message-signatures";
   version = "2.0.0";
   pyproject = true;
@@ -17,7 +17,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "pyauth";
     repo = "http-message-signatures";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-uHsH/kYph50cpLcy4lnu466odexUVvQAYk0ydgtcsM8=";
   };
 
@@ -26,9 +26,7 @@ buildPythonPackage rec {
     hatch-vcs
   ];
 
-  dependencies = [
-    cryptography
-  ];
+  dependencies = [ cryptography ];
 
   nativeCheckInputs = [
     pytestCheckHook
@@ -42,7 +40,8 @@ buildPythonPackage rec {
   meta = {
     description = "Requests authentication module for HTTP Signature";
     homepage = "https://github.com/pyauth/http-message-signatures";
+    changelog = "https://github.com/pyauth/http-message-signatures/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ fab ];
   };
-}
+})
