From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.paramax: 0.0.3 -> 0.0.5
Date: Wed, 28 Jan 2026 20:47:59 +0000
Message-ID: <484851.patch.027ef50d06b7@nixpkgs.nixlore.dev>
In-Reply-To: <484851@nixpkgs.nixlore.dev>
References: <484851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484851/commits/027ef50d06b7eebe6e187331be665a70b9645d7f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/paramax/default.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/paramax/default.nix b/pkgs/development/python-modules/paramax/default.nix
index c224505027b8..26394247a3ee 100644
--- a/pkgs/development/python-modules/paramax/default.nix
+++ b/pkgs/development/python-modules/paramax/default.nix
@@ -16,16 +16,16 @@
   pytestCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "paramax";
-  version = "0.0.3";
+  version = "0.0.5";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "danielward27";
     repo = "paramax";
-    tag = "v${version}";
-    hash = "sha256-aPbYG3UGR8YbRa2GLLrZvYPxRK5LRGMF8HBTpaZmKds=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-UPSnFtypQYtnDRl2GCoy+OQ8Ws7eX+iPsd8WWBsgmlo=";
   };
 
   build-system = [
@@ -48,8 +48,8 @@ buildPythonPackage rec {
   meta = {
     description = "Small library of paramaterizations and parameter constraints for PyTrees";
     homepage = "https://github.com/danielward27/paramax";
-    changelog = "https://github.com/danielward27/paramax/releases/tag/v${version}";
+    changelog = "https://github.com/danielward27/paramax/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ GaetanLepage ];
   };
-}
+})
