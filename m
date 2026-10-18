From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.viaggiatreno-ha: migrate to finalAttrs
Date: Sun, 18 Oct 2026 09:02:27 +0000
Message-ID: <575534.patch.2727d0d90b2f@nixpkgs.nixlore.dev>
In-Reply-To: <575534@nixpkgs.nixlore.dev>
References: <575534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575534/commits/2727d0d90b2fa5c3af2d301de878dadace9bac41
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/viaggiatreno-ha/default.nix            | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/viaggiatreno-ha/default.nix b/pkgs/development/python-modules/viaggiatreno-ha/default.nix
index afea336a36c5..c798e5050fb6 100644
--- a/pkgs/development/python-modules/viaggiatreno-ha/default.nix
+++ b/pkgs/development/python-modules/viaggiatreno-ha/default.nix
@@ -7,7 +7,7 @@
   setuptools,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "viaggiatreno-ha";
   version = "0.2.5";
   pyproject = true;
@@ -15,7 +15,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "monga";
     repo = "viaggiatreno_ha";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-DHsxkj/tMgPrFtV4AlAA+W0jLTtaprNYGqG+U6FTSUk=";
   };
 
@@ -35,10 +35,10 @@ buildPythonPackage rec {
   pythonImportsCheck = [ "viaggiatreno_ha" ];
 
   meta = {
-    changelog = "https://github.com/monga/viaggiatreno_ha/releases/tag/${src.tag}";
     description = "Viaggiatreno API wrapper to use with Home Assistant";
     homepage = "https://github.com/monga/viaggiatreno_ha";
+    changelog = "https://github.com/monga/viaggiatreno_ha/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.gpl3Plus;
     maintainers = [ lib.maintainers.jamiemagee ];
   };
-}
+})
