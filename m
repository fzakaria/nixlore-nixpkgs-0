From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] haskellPackages.amazonka-s3-encryption: unbreak
Date: Sun, 26 Jul 2026 10:43:19 +0000
Message-ID: <545908.patch.21dcddba97d7@nixpkgs.nixlore.dev>
In-Reply-To: <545908@nixpkgs.nixlore.dev>
References: <545908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545908/commits/21dcddba97d769f1b3fa5d0f7e41a2bd32c3d34e
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix       | 2 +-
 .../haskell-modules/configuration-hackage2nix/broken.yaml       | 1 -
 pkgs/development/haskell-modules/hackage-packages.nix           | 2 --
 3 files changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 1d6abb54613c..ba4a2f7e9934 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -3470,7 +3470,7 @@ with haskellLib;
       (warnAfterVersion "2.0")
     ];
     amazonka-s3-encryption = warnAfterVersion "2.0" (
-      setAmazonkaSourceRoot "lib/services/amazonka-s3-encryption" (
+      setAmazonkaSourceRoot "lib/amazonka-s3-encryption" (
         super.amazonka-s3-encryption.override { memory = self.ram; }
       )
     );
diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
index ef8f9a9e97d4..518cd1ad93e1 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
@@ -161,7 +161,6 @@ broken-packages:
   - amazonka-dynamodb-streams # failure in job https://hydra.nixos.org/build/295091422 at 2025-04-22
   - amazonka-iam-policy # failure in job https://hydra.nixos.org/build/233233098 at 2023-09-02
   - amazonka-mtl # failure in job https://hydra.nixos.org/build/295091544 at 2025-04-22
-  - amazonka-s3-encryption # failure in job https://hydra.nixos.org/build/295091601 at 2025-04-22
   - AMI # failure in job https://hydra.nixos.org/build/233232505 at 2023-09-02
   - ampersand # failure in job https://hydra.nixos.org/build/315094859 at 2025-11-29
   - amqp-conduit # failure in job https://hydra.nixos.org/build/233228080 at 2023-09-02
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index cd0cde518977..44ebd3d0aaed 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -73747,8 +73747,6 @@ self: {
       ];
       description = "Amazon Simple Storage Service SDK - Client-Side Encryption";
       license = lib.meta.getLicenseFromSpdxId "MPL-2.0";
-      hydraPlatforms = lib.platforms.none;
-      broken = true;
     }
   ) { };
 
