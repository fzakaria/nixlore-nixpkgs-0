From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.histoprint: migrate to finalAttrs
Date: Thu, 06 Aug 2026 23:30:13 +0000
Message-ID: <550038.patch.b3fab7e8bfb1@nixpkgs.nixlore.dev>
In-Reply-To: <550038@nixpkgs.nixlore.dev>
References: <550038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550038/commits/b3fab7e8bfb185904cde092cfa4b2c5be15d7325
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/histoprint/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/histoprint/default.nix b/pkgs/development/python-modules/histoprint/default.nix
index 614e13fbf284..11db01cfa41c 100644
--- a/pkgs/development/python-modules/histoprint/default.nix
+++ b/pkgs/development/python-modules/histoprint/default.nix
@@ -10,7 +10,7 @@
   pytestCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "histoprint";
   version = "2.7.0";
   pyproject = true;
@@ -18,7 +18,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "scikit-hep";
     repo = "histoprint";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-RIW3azlQH1+F7MIygHIUiBj4Yr1iVEeamUPNGHC605c=";
   };
 
@@ -39,7 +39,8 @@ buildPythonPackage rec {
     description = "Pretty print histograms to the console";
     mainProgram = "histoprint";
     homepage = "https://github.com/scikit-hep/histoprint";
+    changelog = "https://github.com/scikit-hep/histoprint/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ veprbl ];
   };
-}
+})
