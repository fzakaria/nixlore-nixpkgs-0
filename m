From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.badsecrets: migrate to finalAttrs
Date: Mon, 19 Jan 2026 20:22:59 +0000
Message-ID: <481744.patch.3d841bbe4342@nixpkgs.nixlore.dev>
In-Reply-To: <481744@nixpkgs.nixlore.dev>
References: <481744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481744/commits/3d841bbe4342e291715644a12dc0630e0c572fca
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/badsecrets/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/badsecrets/default.nix b/pkgs/development/python-modules/badsecrets/default.nix
index b208c0376c1c..d2eed4774527 100644
--- a/pkgs/development/python-modules/badsecrets/default.nix
+++ b/pkgs/development/python-modules/badsecrets/default.nix
@@ -13,7 +13,7 @@
   viewstate,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "badsecrets";
   version = "0.13.47";
   pyproject = true;
@@ -21,7 +21,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "blacklanternsecurity";
     repo = "badsecrets";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-Yvd9AGbVDOfXep8y+XzwYP2EpTvy+rwyz5hRIe7v4oc=";
   };
 
@@ -50,11 +50,11 @@ buildPythonPackage rec {
   meta = {
     description = "Module for detecting known secrets across many web frameworks";
     homepage = "https://github.com/blacklanternsecurity/badsecrets";
-    changelog = "https://github.com/blacklanternsecurity/badsecrets/releases/tag/${src.tag}";
+    changelog = "https://github.com/blacklanternsecurity/badsecrets/releases/tag/${finalAttrs.src.tag}";
     license = with lib.licenses; [
       agpl3Only
       gpl3Only
     ];
     maintainers = with lib.maintainers; [ fab ];
   };
-}
+})
