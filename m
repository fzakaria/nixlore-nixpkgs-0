From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 079/100] haskellPackages.data-default-instances-*: mark as broken
Date: Thu, 31 Jul 2025 10:49:15 +0000
Message-ID: <429810.patch.5104e593ae5b@nixpkgs.nixlore.dev>
In-Reply-To: <429810@nixpkgs.nixlore.dev>
References: <429810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429810/commits/5104e593ae5b35511dc1702a59183aaed9523c30
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These packages can't be expected to work with data-default >= 0.2
anymore or haven't been revived by upstream (e.g. -dlist and
-old-locale).
---
 .../configuration-hackage2nix/broken.yaml       |  8 ++++++++
 .../haskell-modules/hackage-packages.nix        | 17 +++++++++++++++++
 2 files changed, 25 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
index 56dd9dd4700c..3a0cd128ed51 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
@@ -1164,8 +1164,16 @@ broken-packages:
   - data-concurrent-queue # failure in job https://hydra.nixos.org/build/233252841 at 2023-09-02
   - data-construction # failure in job https://hydra.nixos.org/build/233251464 at 2023-09-02
   - data-constructors # failure in job https://hydra.nixos.org/build/233241097 at 2023-09-02
+  - data-default-instances-base # failure in job https://hydra.nixos.org/build/304235552 at 2025-08-11
+  - data-default-instances-bytestring # failure in job https://hydra.nixos.org/build/304235538 at 2025-08-11
+  - data-default-instances-case-insensitive # failure in job https://hydra.nixos.org/build/304235539 at 2025-08-11
+  - data-default-instances-containers # failure in job https://hydra.nixos.org/build/304235541 at 2025-08-11
+  - data-default-instances-dlist # failure in job https://hydra.nixos.org/build/304235550 at 2025-08-11
   - data-default-instances-new-base # failure in job https://hydra.nixos.org/build/233256824 at 2023-09-02
+  - data-default-instances-old-locale # failure in job https://hydra.nixos.org/build/304235551 at 2025-08-11
   - data-default-instances-text # failure in job https://hydra.nixos.org/build/233209026 at 2023-09-02
+  - data-default-instances-unordered-containers # failure in job https://hydra.nixos.org/build/304235558 at 2025-08-11
+  - data-default-instances-vector # failure in job https://hydra.nixos.org/build/304235557 at 2025-08-11
   - data-dispersal # failure in job https://hydra.nixos.org/build/233242611 at 2023-09-02
   - data-diverse-lens # failure in job https://hydra.nixos.org/build/233221672 at 2023-09-02
   - data-easy # failure in job https://hydra.nixos.org/build/233250802 at 2023-09-02
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index 97d33bbb4bac..37dcef5f1675 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -176249,6 +176249,8 @@ self: {
       ];
       description = "Default instances for types in base";
       license = lib.licenses.bsd3;
+      hydraPlatforms = lib.platforms.none;
+      broken = true;
     }
   ) { };
 
@@ -176272,6 +176274,8 @@ self: {
       ];
       description = "Default instances for (lazy and strict) ByteString, Builder and ShortByteString";
       license = lib.licenses.bsd3;
+      hydraPlatforms = lib.platforms.none;
+      broken = true;
     }
   ) { };
 
@@ -176293,6 +176297,8 @@ self: {
       ];
       description = "Default instance for CI type from case-insensitive package";
       license = lib.licenses.bsd3;
+      hydraPlatforms = lib.platforms.none;
+      broken = true;
     }
   ) { };
 
@@ -176314,6 +176320,8 @@ self: {
       ];
       description = "Default instances for types in containers";
       license = lib.licenses.bsd3;
+      hydraPlatforms = lib.platforms.none;
+      broken = true;
     }
   ) { };
 
@@ -176335,6 +176343,8 @@ self: {
       ];
       description = "Default instances for types in dlist";
       license = lib.licenses.bsd3;
+      hydraPlatforms = lib.platforms.none;
+      broken = true;
     }
   ) { };
 
@@ -176377,6 +176387,8 @@ self: {
       ];
       description = "Default instances for types in old-locale";
       license = lib.licenses.bsd3;
+      hydraPlatforms = lib.platforms.none;
+      broken = true;
     }
   ) { };
 
@@ -176423,6 +176435,8 @@ self: {
       ];
       description = "Default instances for unordered-containers";
       license = lib.licenses.bsd3;
+      hydraPlatforms = lib.platforms.none;
+      broken = true;
     }
   ) { };
 
@@ -176444,6 +176458,8 @@ self: {
       ];
       description = "Default instances for types defined in vector package";
       license = lib.licenses.bsd3;
+      hydraPlatforms = lib.platforms.none;
+      broken = true;
     }
   ) { };
 
@@ -414136,6 +414152,7 @@ self: {
       libraryToolDepends = [ c2hs ];
       description = "FFI bindings to libssh2 SSH2 client library (http://libssh2.org/)";
       license = lib.licenses.bsd3;
+      maintainers = [ lib.maintainers.mpscholten ];
     }
   ) { inherit (pkgs) libssh2; };
 
