From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] terraform.tests.eval: check .unwrapped
Date: Fri, 06 Nov 2026 09:48:53 +0000
Message-ID: <583948.patch.066c32f9cd52@nixpkgs.nixlore.dev>
In-Reply-To: <583948@nixpkgs.nixlore.dev>
References: <583948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583948/commits/066c32f9cd52451798c2b4fbd477a358e6883da7
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/terraform/package.nix | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/te/terraform/package.nix b/pkgs/by-name/te/terraform/package.nix
index 8eae1214a1ad..1a12449c52fc 100644
--- a/pkgs/by-name/te/terraform/package.nix
+++ b/pkgs/by-name/te/terraform/package.nix
@@ -139,12 +139,25 @@ let
 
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
 
   pluggable =
