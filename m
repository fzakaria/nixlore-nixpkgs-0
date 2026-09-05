From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] haskellPackages.http2-tls: fix build
Date: Sat, 05 Sep 2026 16:27:39 +0000
Message-ID: <560252.patch.d174047339b3@nixpkgs.nixlore.dev>
In-Reply-To: <560252@nixpkgs.nixlore.dev>
References: <560252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560252/commits/d174047339b3b20edbe706cd8a528277798d71f9
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../configuration-hackage2nix/main.yaml       |  2 -
 .../haskell-modules/hackage-packages.nix      | 42 -------------------
 2 files changed, 44 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
index aee50142b03d..3370350f7e76 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
@@ -42,8 +42,6 @@ default-package-overrides:
   - hnix-store-remote < 0.7
   # 2025-08-03: need to match stackage version of hosc
   - hsc3 >= 0.21 && < 0.22
-  # 2026-04-19: needs to match tls and crypton-x509-store from Stackage LTS 24
-  - http2-tls < 0.4.6
   # liquidhaskell-boot 0.9.10.1.2 requires this specific version of liquid-fixpoint
   - liquid-fixpoint == 0.9.6.3.2
   # liquidhaskell(-boot) support one GHC at a time, so we choose the one matching the current GHC (9.10)
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index a7f4e6855ed0..6bd449a10f13 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -376863,47 +376863,6 @@ self: {
   ) { };
 
   http2-tls = callPackage (
-    {
-      mkDerivation,
-      base,
-      bytestring,
-      crypton-x509-store,
-      crypton-x509-validation,
-      http2,
-      network,
-      network-control,
-      network-run,
-      recv,
-      time-manager,
-      tls,
-      utf8-string,
-    }:
-    mkDerivation {
-      pname = "http2-tls";
-      version = "0.4.5";
-      sha256 = "0kc7g8ldgm40fsh73r881pxjb87x0m00xnjd0zsl0baaa85f7r4y";
-      isLibrary = true;
-      isExecutable = true;
-      libraryHaskellDepends = [
-        base
-        bytestring
-        crypton-x509-store
-        crypton-x509-validation
-        http2
-        network
-        network-control
-        network-run
-        recv
-        time-manager
-        tls
-        utf8-string
-      ];
-      description = "Library for HTTP/2 over TLS";
-      license = lib.licenses.bsd3;
-    }
-  ) { };
-
-  http2-tls_0_5_4 = callPackage (
     {
       mkDerivation,
       base,
@@ -376943,7 +376902,6 @@ self: {
       ];
       description = "Library for HTTP/2 over TLS";
       license = lib.licenses.bsd3;
-      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
