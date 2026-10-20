From: "Troels Henriksen" <athas@sigkill.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.{cachix-api,cachix,hnix-store-core}: use ram instead of memory
Date: Tue, 20 Oct 2026 14:20:11 +0000
Message-ID: <576428.patch.36232bdf2f07@nixpkgs.nixlore.dev>
In-Reply-To: <576428@nixpkgs.nixlore.dev>
References: <576428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576428/commits/36232bdf2f076ba60dce61f7e1912b9b2c3dcde3
X-GitHub-Login: athas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is similar to the patch for yesod, and for the same reason. This will
become unnecessary once cachix and hnix-store-core are updated upstream.
---
 .../haskell-modules/configuration-common.nix  | 23 +++++++++++++++----
 .../cachix-api-crypton-1.1-and-ram.patch      | 18 +++++++++++++++
 .../patches/cachix-crypton-1.1-and-ram.patch  | 18 +++++++++++++++
 .../hnix-store-core-crypton-1.1-and-ram.patch | 18 +++++++++++++++
 4 files changed, 72 insertions(+), 5 deletions(-)
 create mode 100644 pkgs/development/haskell-modules/patches/cachix-api-crypton-1.1-and-ram.patch
 create mode 100644 pkgs/development/haskell-modules/patches/cachix-crypton-1.1-and-ram.patch
 create mode 100644 pkgs/development/haskell-modules/patches/hnix-store-core-crypton-1.1-and-ram.patch

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 855e3574c2e1..a401088ede26 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -980,7 +980,12 @@ with haskellLib;
   hnix-store-core = warnAfterVersion "0.6.1.0" (doJailbreak super.hnix-store-core);
 
   # hnix doesn't support hnix-store-core >= 0.8: https://github.com/haskell-nix/hnix/pull/1112
-  hnix-store-core_0_8_0_0 = doDistribute super.hnix-store-core_0_8_0_0;
+  # Switch hnix-store-core from memory to ram to match crypton >= 1.1
+  hnix-store-core_0_8_0_0 = doDistribute (
+    appendPatches [
+      ./patches/hnix-store-core-crypton-1.1-and-ram.patch
+    ] (super.hnix-store-core_0_8_0_0.override { memory = self.ram; })
+  );
   hnix-store-db = super.hnix-store-db.override { hnix-store-core = self.hnix-store-core_0_8_0_0; };
   hnix-store-json = super.hnix-store-json.override {
     hnix-store-core = self.hnix-store-core_0_8_0_0;
@@ -3630,11 +3635,17 @@ with haskellLib;
     };
   in
   {
-    cachix-api = overrideSrc {
-      inherit version;
-      src = src + "/cachix-api";
-    } super.cachix-api;
+    # Switch cachix-api from memory to ram to match crypton >= 1.1
+    cachix-api = lib.pipe super.cachix-api [
+      (overrideSrc {
+        inherit version;
+        src = src + "/cachix-api";
+      })
+      (drv: drv.override { memory = self.ram; })
+      (appendPatches [ ./patches/cachix-api-crypton-1.1-and-ram.patch ])
+    ];
 
+    # Switch cachix from memory to ram to match crypton >= 1.1
     cachix = lib.pipe super.cachix [
       (overrideSrc {
         inherit version;
@@ -3646,8 +3657,10 @@ with haskellLib;
           nix = self.hercules-ci-cnix-store.nixPackage;
           hnix-store-core = self.hnix-store-core_0_8_0_0;
           hnix-store-nar = self.hnix-store-nar;
+          memory = self.ram;
         }
       )
+      (appendPatches [ ./patches/cachix-crypton-1.1-and-ram.patch ])
     ];
   }
 )
diff --git a/pkgs/development/haskell-modules/patches/cachix-api-crypton-1.1-and-ram.patch b/pkgs/development/haskell-modules/patches/cachix-api-crypton-1.1-and-ram.patch
new file mode 100644
index 000000000000..2ee1fb626722
--- /dev/null
+++ b/pkgs/development/haskell-modules/patches/cachix-api-crypton-1.1-and-ram.patch
@@ -0,0 +1,18 @@
+crypton >= 1.1 uses ram, not memory. Both expose Data.ByteArray, so keeping
+memory yields a ByteArrayAccess class distinct from the one Digest has an
+instance for.
+
+---
+
+diff --git a/cachix-api.cabal b/cachix-api.cabal
+--- a/cachix-api.cabal
++++ b/cachix-api.cabal
+@@ -96,7 +96,7 @@
+     , exceptions
+     , http-media
+     , jose
+-    , memory
++    , ram                   >=0.20.1 && <0.23
+     , nix-narinfo
+     , protolude
+     , resourcet
diff --git a/pkgs/development/haskell-modules/patches/cachix-crypton-1.1-and-ram.patch b/pkgs/development/haskell-modules/patches/cachix-crypton-1.1-and-ram.patch
new file mode 100644
index 000000000000..e4a55865934b
--- /dev/null
+++ b/pkgs/development/haskell-modules/patches/cachix-crypton-1.1-and-ram.patch
@@ -0,0 +1,18 @@
+crypton >= 1.1 uses ram, not memory. Both expose Data.ByteArray, so keeping
+memory yields a ByteArrayAccess class distinct from the one Digest has an
+instance for.
+
+---
+
+diff --git a/cachix.cabal b/cachix.cabal
+--- a/cachix.cabal
++++ b/cachix.cabal
+@@ -169,7 +169,7 @@
+     , lukko
+     , lzma-conduit
+     , megaparsec              >=7.0.0
+-    , memory
++    , ram                     >=0.20.1 && <0.23
+     , microlens
+     , netrc
+     , network
diff --git a/pkgs/development/haskell-modules/patches/hnix-store-core-crypton-1.1-and-ram.patch b/pkgs/development/haskell-modules/patches/hnix-store-core-crypton-1.1-and-ram.patch
new file mode 100644
index 000000000000..04adfc5aebf0
--- /dev/null
+++ b/pkgs/development/haskell-modules/patches/hnix-store-core-crypton-1.1-and-ram.patch
@@ -0,0 +1,18 @@
+crypton >= 1.1 uses ram, not memory. Both expose Data.ByteArray, so keeping
+memory yields a ByteArrayAccess class distinct from the one Ed25519.Signature
+has an instance for.
+
+---
+
+diff --git a/hnix-store-core.cabal b/hnix-store-core.cabal
+--- a/hnix-store-core.cabal
++++ b/hnix-store-core.cabal
+@@ -87,7 +87,7 @@
+     , filepath
+     , hashable
+     -- Required for crypton low-level type convertion
+-    , memory
++    , ram                   >= 0.20.1 && < 0.23
+     , nix-derivation >= 1.1.1 && <2
+     , some > 1.0.5 && < 2
+     , time
