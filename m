From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] terraform.tests.eval: init
Date: Fri, 06 Nov 2026 09:48:50 +0000
Message-ID: <583948.patch.fbc2679313bf@nixpkgs.nixlore.dev>
In-Reply-To: <583948@nixpkgs.nixlore.dev>
References: <583948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583948/commits/fbc2679313bf9c496f9fc552c8d447ebd3f0e3f4
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Fable 5.1)
---
 pkgs/by-name/te/terraform/package.nix | 16 +++++++++++++++-
 1 file changed, 15 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/te/terraform/package.nix b/pkgs/by-name/te/terraform/package.nix
index 58894e783a30..4545bb646130 100644
--- a/pkgs/by-name/te/terraform/package.nix
+++ b/pkgs/by-name/te/terraform/package.nix
@@ -11,6 +11,7 @@
   writeText,
   terraform-providers,
   installShellFiles,
+  emptyFile,
 }:
 
 let
@@ -68,7 +69,10 @@ let
 
     passthru = {
       inherit plugins;
-      tests = { inherit terraform_plugins_test; };
+      tests = {
+        inherit terraform_plugins_test;
+        eval = evalTests emptyFile;
+      };
     };
 
     meta = {
@@ -133,6 +137,16 @@ let
     in
     test;
 
+  evalTests =
+    ok:
+    # overrideAttrs works on withPlugins and modifies the unwrapped derivation inside
+    # See https://github.com/NixOS/nixpkgs/issues/158620
+    assert
+      (((pluggable package).withPlugins (p: [ p.hashicorp_random ])).overrideAttrs { name = "squee"; })
+      .unwrapped.name == "squee";
+
+    ok;
+
   pluggable =
     terraform:
     let
