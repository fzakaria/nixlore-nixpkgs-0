From: "vijaykumarsvami" <vijaykumarsvami@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] haskellPackages.amazonka-dynamodb: address review feedback
Date: Wed, 30 Sep 2026 09:41:20 +0000
Message-ID: <568551.patch.91970c771ee6@nixpkgs.nixlore.dev>
In-Reply-To: <568551@nixpkgs.nixlore.dev>
References: <568551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568551/commits/91970c771ee669620262e069f9e75e7809ddeb3e
X-GitHub-Login: vijaykumarsvami
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Add doDistribute so hydraPlatforms is restored (unmarkBroken alone
  left it at [], set when the package was marked broken).
- Drop jailbreak on amazonka-dynamodb-attributevalue: nixpkgs' aeson
  (2.2.4.1) already satisfies the upstream ^>=2.2 bound, so it isn't
  needed.
- amazonka-dynamodb-streams depends on amazonka-dynamodb-attributevalue
  too, at the same pinned rev, and was failing the same way. Apply the
  same fix here instead of a follow-up.

All three verified with nix-build.
---
 .../development/haskell-modules/configuration-common.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 9284ad4b9ed3..2d85ddf9d598 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -3409,7 +3409,6 @@ with haskellLib;
         self.hashable
         self.vector
       ];
-      jailbreak = true; # upper aeson bound excludes newer versions nixpkgs ships
       homepage = "https://github.com/brendanhay/amazonka/tree/main/lib/amazonka-dynamodb-attributevalue";
       description = "Package exposing the DynamoDB AttributeValue type for other packages to reuse";
       license = lib.licenses.mpl20;
@@ -3418,6 +3417,14 @@ with haskellLib;
       (setAmazonkaSourceRoot "lib/services/amazonka-dynamodb")
       (addBuildDepends [ self.amazonka-dynamodb-attributevalue ])
       unmarkBroken
+      doDistribute
+    ];
+    # Also needs amazonka-dynamodb-attributevalue, same as amazonka-dynamodb above.
+    amazonka-dynamodb-streams = lib.pipe super.amazonka-dynamodb-streams [
+      (setAmazonkaSourceRoot "lib/services/amazonka-dynamodb-streams")
+      (addBuildDepends [ self.amazonka-dynamodb-attributevalue ])
+      unmarkBroken
+      doDistribute
     ];
     amazonka = warnAfterVersion "2.0" (
       setAmazonkaSourceRoot "lib/amazonka" (doJailbreak super.amazonka)
