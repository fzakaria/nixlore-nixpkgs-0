From: "Jost Alemann" <alemann@posteo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lazyjj: fix build
Date: Fri, 05 Jun 2026 19:54:27 +0000
Message-ID: <528551.patch.b8f7257d1597@nixpkgs.nixlore.dev>
In-Reply-To: <528551@nixpkgs.nixlore.dev>
References: <528551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528551/commits/b8f7257d1597b2f64d154b4eadcb4d8e7b0e5105
X-GitHub-Login: ddogfoodd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

skip a test that failed due to changes to `jj diff`
see:
https://github.com/NixOS/nixpkgs/pull/528347#issuecomment-4633749263
---
 pkgs/by-name/la/lazyjj/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/la/lazyjj/package.nix b/pkgs/by-name/la/lazyjj/package.nix
index 9a79af2c7ed8..6b3d517d7659 100644
--- a/pkgs/by-name/la/lazyjj/package.nix
+++ b/pkgs/by-name/la/lazyjj/package.nix
@@ -35,6 +35,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ];
   doInstallCheck = true;
 
+  checkFlags = [
+    # This tests checks the output of `jj diff`. However, `jj diff` had a change upstream making the test fail. Skip for now, until the test is updated.
+    "--skip=commander::files::tests::get_file_diff"
+  ];
+
   meta = {
     description = "TUI for Jujutsu/jj";
     homepage = "https://github.com/Cretezy/lazyjj";
