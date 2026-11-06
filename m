From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] opentofu.tests.eval: init
Date: Fri, 06 Nov 2026 09:48:46 +0000
Message-ID: <583948.patch.684a1fcc0d1e@nixpkgs.nixlore.dev>
In-Reply-To: <583948@nixpkgs.nixlore.dev>
References: <583948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583948/commits/684a1fcc0d1e6df3617e084ac79a02f3280e21b7
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opentofu/package.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/by-name/op/opentofu/package.nix b/pkgs/by-name/op/opentofu/package.nix
index 7edce0c9678f..1b19df982ba4 100644
--- a/pkgs/by-name/op/opentofu/package.nix
+++ b/pkgs/by-name/op/opentofu/package.nix
@@ -11,6 +11,7 @@
   writeText,
   terraform-providers,
   installShellFiles,
+  emptyFile,
 }:
 
 let
@@ -40,6 +41,7 @@ let
       inherit plugins;
       tests = {
         inherit opentofu_plugins_test;
+        eval = evalTests emptyFile;
       };
     };
 
@@ -120,6 +122,16 @@ let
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
   plugins = removeAttrs terraform-providers [
     "override"
     "overrideDerivation"
