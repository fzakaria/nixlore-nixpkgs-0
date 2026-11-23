From: "Alexandre Esteves" <alexfmpe@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] haskell.packages.ghc910.ghc-tags: add missing dep
Date: Mon, 23 Nov 2026 11:37:30 +0000
Message-ID: <592084.patch.6f3bc70b09af@nixpkgs.nixlore.dev>
In-Reply-To: <592084@nixpkgs.nixlore.dev>
References: <592084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592084/commits/6f3bc70b09af863a62ef27fccd1e66345698596f
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e0de5ef751474b3926a1cd18f0f69efd111dc109)
---
 pkgs/development/haskell-modules/configuration-ghc-9.10.x.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.10.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.10.x.nix
index 271fcaa10d4d..d90ee7485e54 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.10.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.10.x.nix
@@ -75,6 +75,9 @@ in
   # “Unfortunately we are unable to support GHC 9.10.”
   apply-refact = dontDistribute (markBroken super.apply-refact);
 
+  # since expression is generated for 9.12, ghc-lib dep needs to be added manually
+  ghc-tags = doDistribute (addBuildDepends [ self.ghc-lib ] super.ghc-tags);
+
   #
   # Version upgrades
   #
