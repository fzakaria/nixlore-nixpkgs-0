From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.omegaconf: use finalAttrs
Date: Thu, 12 Nov 2026 05:35:48 +0000
Message-ID: <587032.patch.d2d0c78b4814@nixpkgs.nixlore.dev>
In-Reply-To: <587032@nixpkgs.nixlore.dev>
References: <587032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587032/commits/d2d0c78b4814f4e37533fbdc5aeae19b54d1bfaf
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/omegaconf/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/omegaconf/default.nix b/pkgs/development/python-modules/omegaconf/default.nix
index 67d53e1a8f4f..e6c78b393650 100644
--- a/pkgs/development/python-modules/omegaconf/default.nix
+++ b/pkgs/development/python-modules/omegaconf/default.nix
@@ -15,7 +15,7 @@
   replaceVars,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "omegaconf";
   version = "2.3.1";
   pyproject = true;
@@ -23,7 +23,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "hydra-ecosystem";
     repo = "omegaconf";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-HvK6bNInPIkfdpNh8DifH7Wxt8m9uR+Y/qL3voIUw6w=";
   };
 
@@ -78,8 +78,8 @@ buildPythonPackage rec {
   meta = {
     description = "Framework for configuring complex applications";
     homepage = "https://github.com/hydra-ecosystem/omegaconf";
-    changelog = "https://github.com/hydra-ecosystem/omegaconf/blob/v${version}/NEWS.md";
+    changelog = "https://github.com/hydra-ecosystem/omegaconf/blob/${finalAttrs.src.tag}/NEWS.md";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ bcdarwin ];
   };
-}
+})
