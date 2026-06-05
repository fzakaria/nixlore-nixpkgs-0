From: "Jost Alemann" <alemann@posteo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] blazingjj: fix build
Date: Fri, 05 Jun 2026 20:10:21 +0000
Message-ID: <528554.patch.4e6a8838d6d8@nixpkgs.nixlore.dev>
In-Reply-To: <528554@nixpkgs.nixlore.dev>
References: <528554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528554/commits/4e6a8838d6d8f930523f43e01f83462f8f309c96
X-GitHub-Login: ddogfoodd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

skip a test that failed due to changes to `jj diff` see:
https://github.com/NixOS/nixpkgs/pull/528347#issuecomment-4633749263
---
 pkgs/by-name/bl/blazingjj/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/bl/blazingjj/package.nix b/pkgs/by-name/bl/blazingjj/package.nix
index e399293e9b26..a8668045d26e 100644
--- a/pkgs/by-name/bl/blazingjj/package.nix
+++ b/pkgs/by-name/bl/blazingjj/package.nix
@@ -35,6 +35,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ];
   doInstallCheck = true;
 
+  checkFlags = [
+    # This tests checks the output of `jj diff`. However, `jj diff` had a change upstream making the test fail. Skip for now, until the test is updated.
+    "--skip=commander::files::tests::get_file_diff"
+  ];
+
   __structuredAttrs = true;
 
   meta = {
