From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 051/100] haskellPackages.microlens-pro: pin at 0.2.0.3
Date: Mon, 22 Sep 2025 12:33:30 +0000
Message-ID: <445213.patch.5ae5c0ffbfa0@nixpkgs.nixlore.dev>
In-Reply-To: <445213@nixpkgs.nixlore.dev>
References: <445213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445213/commits/5ae5c0ffbfa06ca88fd2557d210e92061b0672dd
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

to match microlens < 0.5 prescribed by Stackage LTS 24.
---
 .../configuration-hackage2nix/main.yaml       |  2 +
 .../haskell-modules/hackage-packages.nix      | 44 +++++++++++++++++++
 2 files changed, 46 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
index a6b2d2fa0217..ce69e1c41e70 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
@@ -40,6 +40,8 @@ default-package-overrides:
   # liquidhaskell(-boot) support one GHC at a time, so we choose the one matching the current GHC (9.10)
   - liquidhaskell == 0.9.10.*
   - liquidhaskell-boot == 0.9.10.*
+  # Needs to match microlens == 0.4.* in Stackage LTS 24
+  - microlens-pro < 0.2.0.4
 # keep-sorted end
 
 # keep-sorted start skip_lines=1 case=no numeric=yes
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index 564cf1cda741..c74f95d74739 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -446195,6 +446195,49 @@ self: {
   ) { };
 
   microlens-pro = callPackage (
+    {
+      mkDerivation,
+      base,
+      containers,
+      microlens,
+      microlens-contra,
+      microlens-platform,
+      microlens-th,
+      mtl,
+      profunctors,
+      tagged,
+      template-haskell,
+      text,
+      th-abstraction,
+      unordered-containers,
+      vector,
+    }:
+    mkDerivation {
+      pname = "microlens-pro";
+      version = "0.2.0.3";
+      sha256 = "1mmj8y7rvfasas1kqpns8aj9mr52rgb8mm8fy5qwmv0ll8r3siik";
+      libraryHaskellDepends = [
+        base
+        containers
+        microlens
+        microlens-contra
+        microlens-platform
+        microlens-th
+        mtl
+        profunctors
+        tagged
+        template-haskell
+        text
+        th-abstraction
+        unordered-containers
+        vector
+      ];
+      description = "Prisms and isomorphisms for microlens";
+      license = lib.licenses.bsd3;
+    }
+  ) { };
+
+  microlens-pro_0_2_0_5 = callPackage (
     {
       mkDerivation,
       base,
@@ -446234,6 +446277,7 @@ self: {
       ];
       description = "Prisms and isomorphisms for microlens";
       license = lib.licenses.bsd3;
+      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
