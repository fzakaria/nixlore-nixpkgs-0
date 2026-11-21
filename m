From: "Alexandre Esteves" <alexfmpe@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 069/100] haskellPackages.primitive-unlifted: patch for quickcheck 2.17
Date: Sat, 21 Nov 2026 12:32:29 +0000
Message-ID: <591265.patch.4f6f5c8b37d1@nixpkgs.nixlore.dev>
In-Reply-To: <591265@nixpkgs.nixlore.dev>
References: <591265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591265/commits/4f6f5c8b37d18df5c6ea6f3b77c145f6f6a5b643
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/haskell-modules/configuration-common.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index cfc894a2b151..1578c21774df 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -347,6 +347,15 @@ with haskellLib;
     })
   ] super.ghc-paths;
 
+  primitive-unlifted = appendPatches [
+    # https://github.com/haskell-primitive/primitive-unlifted/pull/48
+    (pkgs.fetchpatch {
+      name = "support-quickcheck-2.17";
+      url = "https://github.com/haskell-primitive/primitive-unlifted/commit/bb5ffc76f8e79dd225db9e14f3928edeb8ca6b2d.patch";
+      hash = "sha256-FqN4QDjPnYKmwcfjgEq6CYLtC09iXYky6YruxGjaTj0";
+    })
+  ] super.primitive-unlifted;
+
   # Test ldap server test/ldap.js is missing from sdist
   # https://github.com/supki/ldap-client/issues/18
   ldap-client-og = dontCheck super.ldap-client-og;
