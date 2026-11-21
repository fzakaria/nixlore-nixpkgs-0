From: "sterni" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 015/100] haskellPackages.hnix-store*: use 0.9.0.0 everywhere
Date: Sat, 21 Nov 2026 12:31:35 +0000
Message-ID: <591265.patch.a0e7e5ed8b9f@nixpkgs.nixlore.dev>
In-Reply-To: <591265@nixpkgs.nixlore.dev>
References: <591265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591265/commits/a0e7e5ed8b9fb0e644efcc5ae9336ac8a3d530ed
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hnix-store-remote_0_7_0_0 was removed by the package set update and does
not appear to be used anywhere.

Untested, but fixes eval.
---
 .../haskell-modules/configuration-common.nix  | 21 +++++++------------
 1 file changed, 7 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 446291f33053..e4503057c02f 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -972,25 +972,18 @@ with haskellLib;
   # 2025-09-13: too strict bound on algebraic-graphs
   hnix-store-core = warnAfterVersion "0.6.1.0" (doJailbreak super.hnix-store-core);
 
-  # hnix doesn't support hnix-store-core >= 0.8: https://github.com/haskell-nix/hnix/pull/1112
+  # hnix doesn't support hnix-store-core >= 0.7: https://github.com/haskell-nix/hnix/pull/1112
   # Switch hnix-store-core from memory to ram to match crypton >= 1.1
-  hnix-store-core_0_8_0_0 = doDistribute (
-    appendPatches [
-      ./patches/hnix-store-core-crypton-1.1-and-ram.patch
-    ] (super.hnix-store-core_0_8_0_0.override { memory = self.ram; })
-  );
-  hnix-store-db = super.hnix-store-db.override { hnix-store-core = self.hnix-store-core_0_8_0_0; };
+  hnix-store-core_0_9_0_0 = doDistribute (super.hnix-store-core_0_9_0_0);
+  hnix-store-db = super.hnix-store-db.override { hnix-store-core = self.hnix-store-core_0_9_0_0; };
   hnix-store-json = super.hnix-store-json.override {
-    hnix-store-core = self.hnix-store-core_0_8_0_0;
+    hnix-store-core = self.hnix-store-core_0_9_0_0;
   };
   hnix-store-readonly = super.hnix-store-readonly.override {
-    hnix-store-core = self.hnix-store-core_0_8_0_0;
+    hnix-store-core = self.hnix-store-core_0_9_0_0;
   };
-  hnix-store-remote_0_7_0_0 = doDistribute (
-    super.hnix-store-remote_0_7_0_0.override { hnix-store-core = self.hnix-store-core_0_8_0_0; }
-  );
   hnix-store-tests = super.hnix-store-tests.override {
-    hnix-store-core = self.hnix-store-core_0_8_0_0;
+    hnix-store-core = self.hnix-store-core_0_9_0_0;
   };
 
   # Fails for non-obvious reasons while attempting to use doctest.
@@ -3676,7 +3669,7 @@ with haskellLib;
         drv:
         drv.override {
           nix = self.hercules-ci-cnix-store.nixPackage;
-          hnix-store-core = self.hnix-store-core_0_8_0_0;
+          hnix-store-core = self.hnix-store-core_0_9_0_0;
           hnix-store-nar = self.hnix-store-nar;
         }
       )
