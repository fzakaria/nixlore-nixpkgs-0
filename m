From: "nicoo" <nicoo@debian.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] pulumi-terraform-bridge: disable tests (tmp)
Date: Sat, 21 Mar 2026 15:22:18 +0000
Message-ID: <501970.patch.418fa311fe10@nixpkgs.nixlore.dev>
In-Reply-To: <501970@nixpkgs.nixlore.dev>
References: <501970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501970/commits/418fa311fe10283d2e2266115ebb75ad9cbd2678
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am failing to exclude only tests which cannot work in the build sandbox.
---
 pkgs/by-name/pu/pulumi-terraform-bridge/package.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/by-name/pu/pulumi-terraform-bridge/package.nix b/pkgs/by-name/pu/pulumi-terraform-bridge/package.nix
index 4e12dde70c66..b7ab68b27d2d 100644
--- a/pkgs/by-name/pu/pulumi-terraform-bridge/package.nix
+++ b/pkgs/by-name/pu/pulumi-terraform-bridge/package.nix
@@ -19,10 +19,7 @@ buildGoModule rec {
     "tools/pulumi-hcl-lint" # build errors w/ “main module (...) does not contain package”
   ];
 
-  checkFlags = [
-    "-skip=^Test(SchemaGeneration|RandomCreate$)"  # require Internet access
-    "-skip=^TestLogReplayProviderWithProgram$"  # segfaults?
-  ];
+  doCheck = false;
 
   meta = {
     description = "This bridge adapts any Terraform Provider built using the Terraform Plugin SDK for use with Pulumi.";
