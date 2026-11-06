From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] opentofu.tests.eval: check .unwrapped
Date: Fri, 06 Nov 2026 09:48:52 +0000
Message-ID: <583948.patch.e099fbf40945@nixpkgs.nixlore.dev>
In-Reply-To: <583948@nixpkgs.nixlore.dev>
References: <583948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583948/commits/e099fbf409452d838a4d8a64722cdd88dc9f01df
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opentofu/package.nix | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/op/opentofu/package.nix b/pkgs/by-name/op/opentofu/package.nix
index aa7a983da752..3ea8d1b66a82 100644
--- a/pkgs/by-name/op/opentofu/package.nix
+++ b/pkgs/by-name/op/opentofu/package.nix
@@ -124,12 +124,25 @@ let
 
   evalTests =
     ok:
+    let
+      changed = ((pluggable package).overrideAttrs { changed = "foo"; });
+    in
     # overrideAttrs works on withPlugins and modifies the unwrapped derivation inside
     # See https://github.com/NixOS/nixpkgs/issues/158620
     assert
       (((pluggable package).withPlugins (p: [ p.hashicorp_random ])).overrideAttrs { name = "squee"; })
       .unwrapped.name == "squee";
-
+    assert package.drvPath == (pluggable package).unwrapped.drvPath;
+    assert
+      package.drvPath == ((pluggable package).withPlugins (p: [
+        (abort "no need")
+      ])).unwrapped.drvPath;
+    assert changed.drvPath != package.drvPath;
+    assert changed.drvPath == changed.unwrapped.drvPath;
+    assert
+      changed.drvPath == (changed.withPlugins (p: [
+        (abort "no need")
+      ])).unwrapped.drvPath;
     ok;
 
   plugins = removeAttrs terraform-providers [
