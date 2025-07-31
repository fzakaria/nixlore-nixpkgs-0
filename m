From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 018/100] haskellPackages.heist: apply upstream patch for tests
Date: Thu, 31 Jul 2025 10:48:14 +0000
Message-ID: <429810.patch.7eafc3a0ea76@nixpkgs.nixlore.dev>
In-Reply-To: <429810@nixpkgs.nixlore.dev>
References: <429810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429810/commits/7eafc3a0ea767844a59c83293d1f468050d23b3f
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/haskell-modules/configuration-common.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 233e0052415a..ba9260a0bee8 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -2712,6 +2712,15 @@ with haskellLib;
   # Test failure https://gitlab.com/lysxia/ap-normalize/-/issues/2
   ap-normalize = dontCheck super.ap-normalize;
 
+  # Fixes test that checks error messages which is sensitive to GHC/Cabal version changes
+  heist = appendPatches [
+    (pkgs.fetchpatch {
+      name = "heist-fix-ghc-errorr-message-test.patch";
+      url = "https://github.com/snapframework/heist/commit/9c8c963021608f09e93d486e5339e45073c757bc.patch";
+      sha256 = "sha256-lenMCb6o0aAJ8D450JB76cZ49o+LVl2UO9hhAZYPacI=";
+    })
+  ] super.heist;
+
   heist-extra = doJailbreak super.heist-extra; # base <4.18.0.0.0
   unionmount = doJailbreak super.unionmount; # base <4.18
   tailwind = doJailbreak super.tailwind; # base <=4.17.0.0
