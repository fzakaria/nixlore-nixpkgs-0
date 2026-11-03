From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ockam: enable structuredAttrs
Date: Tue, 03 Nov 2026 07:07:53 +0000
Message-ID: <582564.patch.8fd5d52f402a@nixpkgs.nixlore.dev>
In-Reply-To: <582564@nixpkgs.nixlore.dev>
References: <582564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582564/commits/8fd5d52f402ab1487e6fc84d34c23563b4a7b2e0
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/oc/ockam/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/oc/ockam/package.nix b/pkgs/by-name/oc/ockam/package.nix
index 1c292b27a7bb..7a912fcbe9ab 100644
--- a/pkgs/by-name/oc/ockam/package.nix
+++ b/pkgs/by-name/oc/ockam/package.nix
@@ -13,6 +13,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   pname = "ockam";
   version = "0.157.0";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "build-trust";
     repo = "ockam";
@@ -35,7 +37,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   # too many tests fail for now
   doCheck = false;
 
-  cargoBuildFlags = [ "-p ockam" ];
+  cargoBuildFlags = [ "--package=ockam" ];
 
   meta = {
     description = "Orchestrate end-to-end encryption, cryptographic identities, mutual authentication, and authorization policies between distributed applications – at massive scale";
