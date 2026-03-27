From: "Aaron Jheng" <wentworth@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vault: remove postPatch, use finalAttrs
Date: Fri, 27 Mar 2026 03:12:53 +0000
Message-ID: <503938.patch.a91da62e79f2@nixpkgs.nixlore.dev>
In-Reply-To: <503938@nixpkgs.nixlore.dev>
References: <503938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503938/commits/a91da62e79f2cb9084b3c3a46e0390d812630477
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/va/vault/package.nix | 20 +++++++-------------
 1 file changed, 7 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/va/vault/package.nix b/pkgs/by-name/va/vault/package.nix
index 6fad0c51d94f..44281cdb240a 100644
--- a/pkgs/by-name/va/vault/package.nix
+++ b/pkgs/by-name/va/vault/package.nix
@@ -10,14 +10,14 @@
   glibc,
 }:
 
-buildGoModule rec {
+buildGoModule (finalAttrs: {
   pname = "vault";
   version = "1.21.4";
 
   src = fetchFromGitHub {
     owner = "hashicorp";
     repo = "vault";
-    rev = "v${version}";
+    rev = "v${finalAttrs.version}";
     hash = "sha256-1yBvcGKzLZYFWlZJL1iJgDFkiT4g2f84iZCjWi2CwDg=";
   };
 
@@ -25,12 +25,6 @@ buildGoModule rec {
 
   proxyVendor = true;
 
-  postPatch = ''
-    # Remove defunct github.com/hashicorp/go-cmp dependency
-    sed -i '/github\.com\/hashicorp\/go-cmp/d' go.mod
-    sed -i '/github\.com\/hashicorp\/go-cmp/d' go.sum
-  '';
-
   subPackages = [ "." ];
 
   nativeBuildInputs = [
@@ -43,8 +37,8 @@ buildGoModule rec {
   ldflags = [
     "-s"
     "-w"
-    "-X github.com/hashicorp/vault/sdk/version.GitCommit=${src.rev}"
-    "-X github.com/hashicorp/vault/sdk/version.Version=${version}"
+    "-X github.com/hashicorp/vault/sdk/version.GitCommit=${finalAttrs.src.rev}"
+    "-X github.com/hashicorp/vault/sdk/version.Version=${finalAttrs.version}"
     "-X github.com/hashicorp/vault/sdk/version.VersionPrerelease="
   ];
 
@@ -72,9 +66,9 @@ buildGoModule rec {
   };
 
   meta = {
-    homepage = "https://www.vaultproject.io/";
+    homepage = "https://developer.hashicorp.com/vault";
     description = "Tool for managing secrets";
-    changelog = "https://github.com/hashicorp/vault/blob/v${version}/CHANGELOG.md";
+    changelog = "https://github.com/hashicorp/vault/blob/v${finalAttrs.version}/CHANGELOG.md";
     license = lib.licenses.bsl11;
     mainProgram = "vault";
     maintainers = with lib.maintainers; [
@@ -84,4 +78,4 @@ buildGoModule rec {
       techknowlogick
     ];
   };
-}
+})
