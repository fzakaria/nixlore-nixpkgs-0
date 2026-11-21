From: "Alexandre Esteves" <alexfmpe@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 068/100] haskellPackages.ghc-debug-brick: patch for brick 3.0
Date: Sat, 21 Nov 2026 12:32:28 +0000
Message-ID: <591265.patch.a830a0e5f1d9@nixpkgs.nixlore.dev>
In-Reply-To: <591265@nixpkgs.nixlore.dev>
References: <591265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591265/commits/a830a0e5f1d90b769a45747be8d7e3dae53350fd
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/haskell-modules/configuration-common.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 7fd7788a070b..cfc894a2b151 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1777,6 +1777,15 @@ with haskellLib;
   # https://github.com/adnelson/semver-range/issues/15
   semver-range = dontCheck super.semver-range;
 
+  ghc-debug-brick = appendPatches [
+    (fetchpatch {
+      name = "support-brick-3.0.patch";
+      url = "https://gitlab.haskell.org/ghc/ghc-debug/-/commit/f70d6bd727770e69c379e0ef9d7c8c41216a1339.patch";
+      relative = "ghc-debug-brick";
+      sha256 = "sha256-vBbzOhzKeqYss6+1NeGss4b3AWEbhpe+G3/Cno9pWtM";
+    })
+  ] super.ghc-debug-brick;
+
   # 2024-03-02: vty <5.39 - https://github.com/reflex-frp/reflex-ghci/pull/33
   reflex-ghci = warnAfterVersion "0.2.0.1" (doJailbreak super.reflex-ghci);
 
