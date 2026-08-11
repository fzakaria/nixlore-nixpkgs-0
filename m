From: "Philip Kannegaard Hayes" <philiphayes9@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] sgx-azure-dcap-client: 1.13.0-pre0 -> 1.13.1
Date: Tue, 11 Aug 2026 02:19:22 +0000
Message-ID: <551331.patch.63921db5e5f5@nixpkgs.nixlore.dev>
In-Reply-To: <551331@nixpkgs.nixlore.dev>
References: <551331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551331/commits/63921db5e5f5b12cd06cc0be7b1a3282b31a9806
X-GitHub-Login: phlip9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sg/sgx-azure-dcap-client/package.nix | 11 ++++-------
 1 file changed, 4 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/sg/sgx-azure-dcap-client/package.nix b/pkgs/by-name/sg/sgx-azure-dcap-client/package.nix
index 9136f196575f..82dc738e4204 100644
--- a/pkgs/by-name/sg/sgx-azure-dcap-client/package.nix
+++ b/pkgs/by-name/sg/sgx-azure-dcap-client/package.nix
@@ -35,13 +35,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "azure-dcap-client";
-  version = "1.13.0-pre0";
+  version = "1.13.1";
 
   src = fetchFromGitHub {
     owner = "microsoft";
     repo = "azure-dcap-client";
-    rev = "839ac4a2acc11b90cb91a483fcfc0cf7ae6a75c7";
-    hash = "sha256-dVO5cSOcpkOuxql06exS4aLJgvtRg+Oi6k8HBIjwPlg=";
+    tag = finalAttrs.version;
+    hash = "sha256-OdsZd4/iFmWeeC1kbuZ+MBQDQ8sQZPVPLAgxHUl2zsk=";
   };
 
   patches = [
@@ -82,10 +82,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "Interfaces between SGX SDKs and the Azure Attestation SGX Certification Cache";
     homepage = "https://github.com/microsoft/azure-dcap-client";
-    maintainers = with lib.maintainers; [
-      phlip9
-      veehaitch
-    ];
+    maintainers = with lib.maintainers; [ phlip9 ];
     platforms = [ "x86_64-linux" ];
     license = lib.licenses.mit;
   };
