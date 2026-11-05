From: "Markus Theil" <theil.markus@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] haskellPackages.botan-low: fix tests with botan3 3.14
Date: Thu, 05 Nov 2026 08:50:03 +0000
Message-ID: <583520.patch.0ca988fcc6a2@nixpkgs.nixlore.dev>
In-Reply-To: <583520@nixpkgs.nixlore.dev>
References: <583520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583520/commits/0ca988fcc6a2edd33a074b110ded528324dd56ee
X-GitHub-Login: thillux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Botan 3.14 rejects DSA parameters with q larger than 256 bits, so the
DSA tests can no longer use the modp/ietf/1024 group; use dsa/jce/1024
for DSA instead. It also reports a PBKDF2 spec without PRF as not
implemented instead of as a bad parameter, adjust the expected exception.

Assisted-by: Claude Code (claude-opus-5-5)
Signed-off-by: Markus Theil <theil.markus@gmail.com>
---
 .../haskell-modules/configuration-common.nix  | 18 +++---
 .../patches/botan-low-botan-3.14-tests.patch  | 61 +++++++++++++++++++
 2 files changed, 72 insertions(+), 7 deletions(-)
 create mode 100644 pkgs/development/haskell-modules/patches/botan-low-botan-3.14-tests.patch

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index cf50a2c5f350..025fbc11cbce 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -2993,13 +2993,17 @@ with haskellLib;
   stripe-signature = doJailbreak super.stripe-signature;
   stripe-wreq = doJailbreak super.stripe-wreq;
 
-  # 2026-05-10: Remove again, when hackage bump is recent enough
-  botan-low = overrideCabal {
-    version = "0.2.0.1";
-    sha256 = "sha256-yC+GJDNO58TIc197Mgn/vqpt4fY3YghLhJfmGkQjsxk=";
-    revision = null;
-    editedCabalFile = null;
-  } (warnAfterVersion "0.2.0.1" super.botan-low);
+  # 2026-05-10: Remove overrideCabal again, when hackage bump is recent enough
+  # 2026-11-05: Adapt tests to Botan 3.14, which rejects DSA groups with
+  # q > 256 bits and reports PBKDF2 without a PRF as not implemented
+  botan-low = appendPatch ./patches/botan-low-botan-3.14-tests.patch (
+    overrideCabal {
+      version = "0.2.0.1";
+      sha256 = "sha256-yC+GJDNO58TIc197Mgn/vqpt4fY3YghLhJfmGkQjsxk=";
+      revision = null;
+      editedCabalFile = null;
+    } (warnAfterVersion "0.2.0.1" super.botan-low)
+  );
 
   # 2026-05-10: Remove again, when hackage bump is recent enough
   botan-bindings = overrideCabal {
diff --git a/pkgs/development/haskell-modules/patches/botan-low-botan-3.14-tests.patch b/pkgs/development/haskell-modules/patches/botan-low-botan-3.14-tests.patch
new file mode 100644
index 000000000000..30a5bcd45478
--- /dev/null
+++ b/pkgs/development/haskell-modules/patches/botan-low-botan-3.14-tests.patch
@@ -0,0 +1,61 @@
+--- a/test/Test/Botan/Low/PubKey/Sign.hs
++++ b/test/Test/Botan/Low/PubKey/Sign.hs
+@@ -22,8 +22,9 @@
+ ecGroup :: ByteString
+ ecGroup = "secp256r1"
+ 
++-- Botan >= 3.14 rejects DSA parameters with q larger than 256 bits
+ dlGroup :: ByteString
+-dlGroup = "modp/ietf/1024"
++dlGroup = "dsa/jce/1024"
+ 
+ sha :: ByteString
+ sha = "SHA-256"
+--- a/test/Test/Botan/Low/PubKey/Verify.hs
++++ b/test/Test/Botan/Low/PubKey/Verify.hs
+@@ -25,8 +25,9 @@
+ ecGroup :: ByteString
+ ecGroup = "secp256r1"
+ 
++-- Botan >= 3.14 rejects DSA parameters with q larger than 256 bits
+ dlGroup :: ByteString
+-dlGroup = "modp/ietf/1024"
++dlGroup = "dsa/jce/1024"
+ 
+ sha :: ByteString
+ sha = "SHA-256"
+--- a/test/Test/Botan/Low/PubKey.hs
++++ b/test/Test/Botan/Low/PubKey.hs
+@@ -27,6 +27,10 @@
+ dlGroup :: ByteString
+ dlGroup = "modp/ietf/1024"
+ 
++-- Botan >= 3.14 rejects DSA parameters with q larger than 256 bits
++dsaGroup :: ByteString
++dsaGroup = "dsa/jce/1024"
++
+ -- TODO: More exhaustive testing in botan
+ -- pks :: [(PKName, PKParams)]
+ pks :: [(ByteString, ByteString)]
+@@ -34,7 +38,7 @@
+     [ ("RSA", "2048")
+     , ("SM2", ecGroup)
+     , ("ElGamal", dlGroup)
+-    , ("DSA", dlGroup)
++    , ("DSA", dsaGroup)
+     , ("ECDSA", ecGroup)
+     , ("ECKCDSA", ecGroup)
+     , ("ECGDSA", ecGroup)
+--- a/test/Test/Botan/Low/PwdHash.hs
++++ b/test/Test/Botan/Low/PwdHash.hs
+@@ -106,8 +106,8 @@
+ test_pwdhash_badSchemeName useTimed = do
+     -- PBKDF2
+     go PBKDF2 >>= \case
+-      Left BadParameterException{} -> pure ()
+-      Right{} -> assertFailure "got success, but expected BadParameterException"
++      Left NotImplementedException{} -> pure ()
++      Right{} -> assertFailure "got success, but expected NotImplementedException"
+     go (pbkdf2 HMAC) >>= \case
+       Left NotImplementedException{} -> pure ()
+       Right{} -> assertFailure "got success, but expected NotImplementedException"
