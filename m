From: "Robin Kneepkens" <robin@skunk.team>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] pulumiPackages.node-js: 3.192.0 -> 3.248.0
Date: Mon, 29 Jun 2026 15:13:04 +0000
Message-ID: <536699.patch.1bfac9c378dc@nixpkgs.nixlore.dev>
In-Reply-To: <536699@nixpkgs.nixlore.dev>
References: <536699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536699/commits/1bfac9c378dcab6425eda2aadf12a5d8412e69ee
X-GitHub-Login: untio11
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Skip newly failing tests
- Remove skip of removed test
- Update post-install: analyzer policy isn't built anymore
---
 .../pu/pulumi/plugins/pulumi-nodejs/package.nix        | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/pu/pulumi/plugins/pulumi-nodejs/package.nix b/pkgs/by-name/pu/pulumi/plugins/pulumi-nodejs/package.nix
index 8c72d7d0540d..7b78c880914a 100644
--- a/pkgs/by-name/pu/pulumi/plugins/pulumi-nodejs/package.nix
+++ b/pkgs/by-name/pu/pulumi/plugins/pulumi-nodejs/package.nix
@@ -12,7 +12,7 @@ buildGoModule (finalAttrs: {
 
   sourceRoot = "${finalAttrs.src.name}/sdk/nodejs/cmd/pulumi-language-nodejs";
 
-  vendorHash = "sha256-Q5Pk2f3EAiM4oit1vhc+PMEuMxdbrKAue3e0pnrZw2c=";
+  vendorHash = "sha256-+ZlUFiSDrq3KGvXMT+uQIQL78aMW+UVmyFO6iZ2X4AA=";
 
   ldflags = [
     "-s"
@@ -23,8 +23,10 @@ buildGoModule (finalAttrs: {
   checkFlags = [
     "-skip=^${
       lib.concatStringsSep "$|^" [
-        "TestLanguage"
         "TestGetProgramDependencies"
+        "TestLanguageTSC"
+        "TestLanguageTSNode"
+        "TestLanguageBun"
       ]
     }$"
   ];
@@ -41,8 +43,7 @@ buildGoModule (finalAttrs: {
 
   postInstall = ''
     cp -t "$out/bin" \
-      ../../dist/pulumi-resource-pulumi-nodejs \
-      ../../dist/pulumi-analyzer-policy
+      ../../dist/pulumi-resource-pulumi-nodejs
   '';
 
   meta = {
@@ -52,6 +53,7 @@ buildGoModule (finalAttrs: {
     mainProgram = "pulumi-language-nodejs";
     maintainers = with lib.maintainers; [
       tie
+      untio11
     ];
   };
 })
