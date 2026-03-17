From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] oci-cli: migrate to finalAttrs and add meta.changelog
Date: Tue, 17 Mar 2026 08:38:46 +0000
Message-ID: <500664.patch.8bd3f73b331b@nixpkgs.nixlore.dev>
In-Reply-To: <500664@nixpkgs.nixlore.dev>
References: <500664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500664/commits/8bd3f73b331bd423ccd0c379d471e2b239fa1db9
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/oc/oci-cli/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/oc/oci-cli/package.nix b/pkgs/by-name/oc/oci-cli/package.nix
index 7b5a62c7c004..fdf38fb008f7 100644
--- a/pkgs/by-name/oc/oci-cli/package.nix
+++ b/pkgs/by-name/oc/oci-cli/package.nix
@@ -24,7 +24,7 @@ let
   };
 in
 
-py.pkgs.buildPythonApplication rec {
+py.pkgs.buildPythonApplication (finalAttrs: {
   pname = "oci-cli";
   version = "3.76.0";
   pyproject = true;
@@ -32,7 +32,7 @@ py.pkgs.buildPythonApplication rec {
   src = fetchFromGitHub {
     owner = "oracle";
     repo = "oci-cli";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-3fmehq8jM9S2ICxD+4+bEEJqtn/bgV5UW3mveJl+Z7A=";
   };
 
@@ -108,6 +108,7 @@ py.pkgs.buildPythonApplication rec {
   meta = {
     description = "Command Line Interface for Oracle Cloud Infrastructure";
     homepage = "https://docs.cloud.oracle.com/iaas/Content/API/Concepts/cliconcepts.htm";
+    changelog = "https://github.com/oracle/oci-cli/releases/tag/v${finalAttrs.version}";
     license = with lib.licenses; [
       asl20 # or
       upl
@@ -118,4 +119,4 @@ py.pkgs.buildPythonApplication rec {
       FKouhai
     ];
   };
-}
+})
