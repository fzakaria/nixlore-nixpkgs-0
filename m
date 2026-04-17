From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 61/73] haskellPackages.kdl-hs: skip broken test suite
Date: Fri, 17 Apr 2026 12:29:24 +0000
Message-ID: <510883.patch.b84c4e5221e8@nixpkgs.nixlore.dev>
In-Reply-To: <510883@nixpkgs.nixlore.dev>
References: <510883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510883/commits/b84c4e5221e8c983d27cc2594c1ffb27ef325da5
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index e3ff003b80c2..c8a7b1611737 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -422,6 +422,10 @@ with haskellLib;
       dontCheck
       super.bloomfilter-blocked;
 
+  # Missing files necessary for test suite compilation
+  # https://github.com/brandonchinn178/kdl-hs/issues/33
+  kdl-hs = dontCheck super.kdl-hs;
+
   # support for transformers >= 0.6
   lifted-base = appendPatch (fetchpatch {
     url = "https://github.com/basvandijk/lifted-base/commit/6b61483ec7fd0d5d5d56ccb967860d42740781e8.patch";
