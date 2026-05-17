From: "sterni" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 019/100] darcs: move fgl dep removal into patch
Date: Sun, 17 May 2026 14:02:59 +0000
Message-ID: <521260.patch.79f8691e65d9@nixpkgs.nixlore.dev>
In-Reply-To: <521260@nixpkgs.nixlore.dev>
References: <521260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521260/commits/79f8691e65d9dd118a6dee3fea50dd6e5478a027
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-common.nix        | 12 +++---------
 .../patches/darcs-remove-fgl-dependency.patch       | 13 +++++++++++++
 2 files changed, 16 insertions(+), 9 deletions(-)
 create mode 100644 pkgs/development/haskell-modules/patches/darcs-remove-fgl-dependency.patch

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 286bc882fdd0..9e8e57bcc791 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -2134,15 +2134,6 @@ with haskellLib;
       );
 
   darcs = lib.pipe (super.darcs.override { fgl = null; }) [
-    (overrideCabal (drv: {
-      # fgl isn’t used; removing it avoids cross-compilation failures.
-      #
-      # See: https://hub.darcs.net/darcs/darcs-reviewed/patch/3a8e57ef9fed776f62a3538f8842b6593546e368
-      postPatch = (drv.postPatch or "") + ''
-        substituteInPlace darcs.cabal \
-          --replace-fail "fgl               >= 5.5.2.3 && < 5.9," ""
-      '';
-    }))
     (appendPatches [
       # Cabal 3.12 support in Setup.hs
       # https://hub.darcs.net/darcs/darcs-reviewed/patch/50d9b0b402a896c83aa7929a50a0e0449838600f
@@ -2154,6 +2145,9 @@ with haskellLib;
       ./patches/darcs-cabal-3.14.patch
       # Lift bounds for GHC 9.12 / Stackage Nightly 2026-06-16
       ./patches/darcs-stackage-nightly-2026-06-16.patch
+      # fgl isn’t used; removing it avoids cross-compilation failures.
+      # https://hub.darcs.net/darcs/darcs-reviewed/patch/3a8e57ef9fed776f62a3538f8842b6593546e368
+      ./patches/darcs-remove-fgl-dependency.patch
     ])
   ];
 
diff --git a/pkgs/development/haskell-modules/patches/darcs-remove-fgl-dependency.patch b/pkgs/development/haskell-modules/patches/darcs-remove-fgl-dependency.patch
new file mode 100644
index 000000000000..7c0ef58c0324
--- /dev/null
+++ b/pkgs/development/haskell-modules/patches/darcs-remove-fgl-dependency.patch
@@ -0,0 +1,13 @@
+Remove unused dependency.
+
+--- old/darcs.cabal	1970-01-01 01:00:01.000000000 +0100
++++ new/darcs.cabal	2026-08-13 14:15:19.498074382 +0200
+@@ -427,7 +427,7 @@
+                       mtl               >= 2.2.1 && < 2.4,
+                       transformers      >= 0.4.2.0 && < 0.7,
+                       parsec            >= 3.1.9 && < 3.2,
+-                      fgl               >= 5.5.2.3 && < 5.9,
++                      
+                       html              >= 1.0.1.2 && < 1.1,
+                       filepath          >= 1.4.1 && < 1.6,
+                       haskeline         >= 0.7.2 && < 0.9,
