From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] lib.customisation.makeCallPackageWithArgSelectors: init
Date: Sun, 26 Oct 2025 11:52:50 +0000
Message-ID: <455805.patch.f9e2c1958a84@nixpkgs.nixlore.dev>
In-Reply-To: <455805@nixpkgs.nixlore.dev>
References: <455805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455805/commits/f9e2c1958a8477bbd0d769487eda4fbf1a94fb6a
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/customisation.nix | 13 +++++++++++++
 lib/default.nix       |  1 +
 2 files changed, 14 insertions(+)

diff --git a/lib/customisation.nix b/lib/customisation.nix
index c7c1c8d3f79d..302cc48b8882 100644
--- a/lib/customisation.nix
+++ b/lib/customisation.nix
@@ -398,6 +398,19 @@ rec {
     else
       mapAttrs mkAttrOverridable pkgs;
 
+  makeCallPackageWithArgSelectors =
+    callPackage: fn: extraArgSelectors:
+    let
+      f = if isFunction fn then fn else import fn;
+      f' = if isAttrs f then f else mirrorFunctionArgs f f;
+    in
+    callPackage (
+      f'
+      // {
+        argSelectors = f.argSelectors or { } // extraArgSelectors;
+      }
+    ) { };
+
   /**
     Add attributes to each output of a derivation without changing
     the derivation itself and check a given condition when evaluating.
diff --git a/lib/default.nix b/lib/default.nix
index e10332ca58dd..57e690c62a93 100644
--- a/lib/default.nix
+++ b/lib/default.nix
@@ -391,6 +391,7 @@ let
         makeOverridable
         callPackageWith
         callPackagesWith
+        makeCallPackageWithArgSelectors
         extendDerivation
         hydraJob
         makeScope
