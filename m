From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/21] haskellPackages.xml-conduit: drop released patch
Date: Mon, 28 Jul 2025 23:02:10 +0000
Message-ID: <429212.patch.514464e80421@nixpkgs.nixlore.dev>
In-Reply-To: <429212@nixpkgs.nixlore.dev>
References: <429212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429212/commits/514464e80421c78224c32aa0f736bade1338733e
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 8 --------
 1 file changed, 8 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index d815109f5251..91cc3628c136 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -779,14 +779,6 @@ with haskellLib;
   # https://github.com/alphaHeavy/lzma-conduit/issues/23
   lzma-conduit = doJailbreak super.lzma-conduit;
 
-  # doctest suite needs adjustment with GHC 9.12
-  xml-conduit = appendPatch (pkgs.fetchpatch {
-    name = "xml-conduit-ghc-9.12.patch";
-    url = "https://github.com/snoyberg/xml/commit/73ce67029c61decaa6525536377a15581325fd9e.patch";
-    sha256 = "1gvdhwz7f6rw28xqm82h1kx2kwbdvigipfcb0y66520lvd544sm6";
-    stripLen = 1;
-  }) super.xml-conduit;
-
   # 2020-06-05: HACK: does not pass own build suite - `dontCheck`
   # 2024-01-15: too strict bound on free < 5.2
   hnix = doJailbreak (
