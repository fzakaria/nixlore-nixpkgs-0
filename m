From: =?utf-8?q?=C2=B7=F0=90=91=91=F0=90=91=B4=F0=90=91=95=F0=90=91=91?= =?utf-8?q?=F0=90=91=A9=F0=90=91=A4?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellModules.darcs: drop unused fgl
Date: Sat, 18 Jul 2026 23:03:13 +0000
Message-ID: <543351.patch.a8a9d12bac0d@nixpkgs.nixlore.dev>
In-Reply-To: <543351@nixpkgs.nixlore.dev>
References: <543351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543351/commits/a8a9d12bac0df171200435b540f72910a92cad80
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-common.nix  | 27 +++++++++++++------
 1 file changed, 19 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index ba1a366d4e83..30c7a6d49829 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -2042,14 +2042,25 @@ with haskellLib;
         } super.regex-compat-tdfa
       );
 
-  darcs = appendPatches [
-    # Cabal 3.12 support in Setup.hs
-    # https://hub.darcs.net/darcs/darcs-reviewed/patch/50d9b0b402a896c83aa7929a50a0e0449838600f
-    ./patches/darcs-cabal-3.12.patch
-    # GHC 9.10 patch plus lifted constraints for hashable
-    # https://hub.darcs.net/darcs/darcs-reviewed/patch/32646b190e019de21a103e950c4eccdd66f7eadc
-    ./patches/darcs-stackage-lts-23.patch
-  ] super.darcs;
+  darcs = lib.pipe (super.darcs.override { fgl = null; }) [
+    (overrideCabal (drv: {
+      # fgl isn’t used; removing it avoids cross-compilation failures.
+      #
+      # See: https://hub.darcs.net/darcs/darcs-reviewed/patch/3a8e57ef9fed776f62a3538f8842b6593546e368
+      postPatch = (drv.postPatch or "") + ''
+        substituteInPlace darcs.cabal \
+          --replace-fail "fgl               >= 5.5.2.3 && < 5.9," ""
+      '';
+    }))
+    (appendPatches [
+      # Cabal 3.12 support in Setup.hs
+      # https://hub.darcs.net/darcs/darcs-reviewed/patch/50d9b0b402a896c83aa7929a50a0e0449838600f
+      ./patches/darcs-cabal-3.12.patch
+      # GHC 9.10 patch plus lifted constraints for hashable
+      # https://hub.darcs.net/darcs/darcs-reviewed/patch/32646b190e019de21a103e950c4eccdd66f7eadc
+      ./patches/darcs-stackage-lts-23.patch
+    ])
+  ];
 
   # 2025-02-11: Too strict bounds on hedgehog < 1.5, hspec-hedgehog < 0.2
   validation-selective = doJailbreak super.validation-selective;
