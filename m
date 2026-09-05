From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] haskellPackages.x509-ocsp: fix build
Date: Sat, 05 Sep 2026 16:27:40 +0000
Message-ID: <560252.patch.f3f3cd05593e@nixpkgs.nixlore.dev>
In-Reply-To: <560252@nixpkgs.nixlore.dev>
References: <560252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560252/commits/f3f3cd05593ecbe9e8fe7303ede3ff198f40f4f3
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../configuration-hackage2nix/main.yaml       |  2 -
 .../haskell-modules/hackage-packages.nix      | 45 -------------------
 2 files changed, 47 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
index 3370350f7e76..1aaff11b33c6 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
@@ -58,8 +58,6 @@ default-package-overrides:
   - rhine-bayes < 1.6
   # 2026-06-24: compatibility with mighttpd2-4.0.9
   - wai-app-file-cgi < 3.2
-  # 2026-02-08: compatibility with crypton-x509* in Stackage LTS 24
-  - x509-ocsp < 0.4.1.0
 # keep-sorted end
 
 # keep-sorted start skip_lines=1 case=no numeric=yes
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index 6bd449a10f13..439dd5b63bfa 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -770330,50 +770330,6 @@ self: {
   ) { };
 
   x509-ocsp = callPackage (
-    {
-      mkDerivation,
-      asn1-encoding,
-      asn1-types,
-      base,
-      bytestring,
-      cryptohash-sha1,
-      crypton-x509,
-      crypton-x509-validation,
-      HUnit,
-      pem,
-    }:
-    mkDerivation {
-      pname = "x509-ocsp";
-      version = "0.4.0.1";
-      sha256 = "0pq1xxa5wl5gprkxjc31112mi9s8q4i5anr698hssziaglh4h13r";
-      revision = "2";
-      editedCabalFile = "19ikss9ln3y4jpwjx7jlqm7wrnhwdscm28z0ll9qa92snrw2vbkq";
-      enableSeparateDataOutput = true;
-      libraryHaskellDepends = [
-        asn1-encoding
-        asn1-types
-        base
-        bytestring
-        cryptohash-sha1
-        crypton-x509
-        crypton-x509-validation
-      ];
-      testHaskellDepends = [
-        asn1-encoding
-        asn1-types
-        base
-        bytestring
-        crypton-x509
-        crypton-x509-validation
-        HUnit
-        pem
-      ];
-      description = "Basic X509 OCSP implementation";
-      license = lib.meta.getLicenseFromSpdxId "BSD-3-Clause";
-    }
-  ) { };
-
-  x509-ocsp_0_5_2_1 = callPackage (
     {
       mkDerivation,
       base,
@@ -770414,7 +770370,6 @@ self: {
       ];
       description = "Basic X509 OCSP implementation";
       license = lib.meta.getLicenseFromSpdxId "BSD-3-Clause";
-      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
