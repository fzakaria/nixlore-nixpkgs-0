From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] lib.attrsets.recurseIntoAttrsRelease: init
Date: Mon, 19 Jan 2026 12:53:37 +0000
Message-ID: <481627.patch.3862454a3a3e@nixpkgs.nixlore.dev>
In-Reply-To: <481627@nixpkgs.nixlore.dev>
References: <481627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481627/commits/3862454a3a3eecd0ad2778e65873a061e0b3ec09
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This function is there to mark an attrset to be evaled by CI and Hydra
but not be evaled by tooling used to search for packages.
---
 lib/attrsets.nix | 43 +++++++++++++++++++++++++++++++++++++++++++
 lib/default.nix  |  1 +
 2 files changed, 44 insertions(+)

diff --git a/lib/attrsets.nix b/lib/attrsets.nix
index 0e79a3b5a39b..ec37eeab5982 100644
--- a/lib/attrsets.nix
+++ b/lib/attrsets.nix
@@ -2216,6 +2216,49 @@ rec {
   */
   dontRecurseIntoAttrs = attrs: attrs // { recurseForDerivations = false; };
 
+  /**
+    Make CI and Hydra consider the contents of the resulting attribute set
+    when looking for what to build, find, etc.
+
+    In comparison to `rerecurseIntoAttrs` this does affect user-facing Nix tools.
+
+    This function only affects a single attribute set;
+    it does not apply itself recursively for nested attribute sets.
+    # Inputs
+
+    `attrs`
+
+    : An attribute set to scan for derivations.
+
+    # Type
+
+    ```
+    recurseIntoAttrsRelease :: AttrSet -> AttrSet
+    ```
+
+    # Examples
+    :::{.example}
+    ## `lib.attrsets.recurseIntoAttrsRelease` usage example
+
+    ```nix
+    { pkgs ? import <nixpkgs> {} }:
+    {
+      myTools = pkgs.lib.recurseIntoAttrsRelease {
+        inherit (pkgs) hello figlet;
+      };
+    }
+    ```
+
+    :::
+  */
+  recurseIntoAttrsRelease =
+    attrs:
+    attrs
+    // {
+      recurseForDerivations = false;
+      recurseForRelease = true;
+    };
+
   /**
     `unionOfDisjoint x y` is equal to `x // y`, but accessing attributes present
     in both `x` and `y` will throw an error.  This operator is commutative, unlike `//`.
diff --git a/lib/default.nix b/lib/default.nix
index 661f76bed0ef..489283b3636e 100644
--- a/lib/default.nix
+++ b/lib/default.nix
@@ -225,6 +225,7 @@ let
         chooseDevOutputs
         recurseIntoAttrs
         dontRecurseIntoAttrs
+        recurseIntoAttrsRelease
         cartesianProduct
         mapCartesianProduct
         updateManyAttrsByPath
