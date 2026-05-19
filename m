From: "kaynetik" <aleksandar@nesovic.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] tfenv: add version test
Date: Tue, 19 May 2026 09:10:53 +0000
Message-ID: <521878.patch.f412499a6259@nixpkgs.nixlore.dev>
In-Reply-To: <521878@nixpkgs.nixlore.dev>
References: <521878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521878/commits/f412499a6259c2fd39418097faf88aa31d4a7767
X-GitHub-Login: kaynetik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add passthru.tests.version so the wrapper is exercised on every refresh.
---
 pkgs/by-name/tf/tfenv/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/tf/tfenv/package.nix b/pkgs/by-name/tf/tfenv/package.nix
index 98c4b18c71b6..c716d38d6fe3 100644
--- a/pkgs/by-name/tf/tfenv/package.nix
+++ b/pkgs/by-name/tf/tfenv/package.nix
@@ -10,6 +10,7 @@
   gawk,
   gnugrep,
   gnused,
+  testers,
   unzip,
 }:
 
@@ -69,7 +70,12 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     ln -s $out/share/tfenv/bin/terraform $out/bin/terraform
   '';
 
-  passthru.updateScript = nix-update-script { };
+  passthru = {
+    updateScript = nix-update-script { };
+    tests.version = testers.testVersion {
+      package = finalAttrs.finalPackage.tfenv;
+    };
+  };
 
   meta = {
     description = "Terraform version manager";
