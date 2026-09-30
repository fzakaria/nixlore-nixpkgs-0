From: "vijaykumarsvami" <vijaykumarsvami@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] haskellPackages.amazonka-dynamodb: unbreak by packaging amazonka-dynamodb-attributevalue
Date: Wed, 30 Sep 2026 09:41:19 +0000
Message-ID: <568551.patch.8cd82ef30713@nixpkgs.nixlore.dev>
In-Reply-To: <568551@nixpkgs.nixlore.dev>
References: <568551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568551/commits/8cd82ef30713492afe6cbc51f337722c0023fe73
X-GitHub-Login: vijaykumarsvami
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

amazonka-dynamodb-attributevalue is the DynamoDB AttributeValue type,
split out of the amazonka git tree (the same commit nixpkgs already
pins for the rest of the amazonka family, see the "2025-01-24" comment
above) into its own package. It was never published to Hackage, so
nixpkgs has no way to satisfy amazonka-dynamodb's dependency on it,
which is why amazonka-dynamodb is marked broken.

Package it from the amazonkaSrc already fetched for the rest of the
family, and add it as a build dependency of amazonka-dynamodb.

Verified evaluation (amazonka-dynamodb.meta.broken is now false) and
build (both amazonka-dynamodb-attributevalue and amazonka-dynamodb
build successfully) against this tree.
---
 .../haskell-modules/configuration-common.nix  | 24 +++++++++++++++++++
 1 file changed, 24 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index c14aa1ebb93f..9284ad4b9ed3 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -3395,6 +3395,30 @@ with haskellLib;
         self.microlens-pro
       ])
     ];
+    # amazonka-dynamodb needs the DynamoDB AttributeValue type, split out of
+    # the same amazonka git tree into its own package that isn't published to
+    # Hackage, which is why amazonka-dynamodb is otherwise marked broken.
+    amazonka-dynamodb-attributevalue = self.mkDerivation {
+      pname = "amazonka-dynamodb-attributevalue";
+      version = "2.0-unstable-2025-04-16";
+      src = amazonkaSrc + "/lib/amazonka-dynamodb-attributevalue";
+      libraryHaskellDepends = [
+        self.aeson
+        self.amazonka-core
+        self.containers
+        self.hashable
+        self.vector
+      ];
+      jailbreak = true; # upper aeson bound excludes newer versions nixpkgs ships
+      homepage = "https://github.com/brendanhay/amazonka/tree/main/lib/amazonka-dynamodb-attributevalue";
+      description = "Package exposing the DynamoDB AttributeValue type for other packages to reuse";
+      license = lib.licenses.mpl20;
+    };
+    amazonka-dynamodb = lib.pipe super.amazonka-dynamodb [
+      (setAmazonkaSourceRoot "lib/services/amazonka-dynamodb")
+      (addBuildDepends [ self.amazonka-dynamodb-attributevalue ])
+      unmarkBroken
+    ];
     amazonka = warnAfterVersion "2.0" (
       setAmazonkaSourceRoot "lib/amazonka" (doJailbreak super.amazonka)
     );
