From: "Akshay Mankar" <axeman@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.cabal-plan-bounds: Jailbreak to support latest deps
Date: Sun, 26 Jul 2026 19:04:09 +0000
Message-ID: <546033.patch.9728ac8f06ec@nixpkgs.nixlore.dev>
In-Reply-To: <546033@nixpkgs.nixlore.dev>
References: <546033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546033/commits/9728ac8f06ecd53a0cfeb1c7870fe0f216515608
X-GitHub-Login: akshaymankar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index ca842883fe8d..bf1fde25a5a4 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -320,6 +320,10 @@ with haskellLib;
   # https://github.com/raehik/bytezap/pull/4
   bytezap = doJailbreak super.bytezap;
 
+  # 2026-07-26: Allow Cabal-syntax 3.16, optparse-applicative 0.19, containers 0.8 and base 4.22.
+  # https://github.com/nomeata/cabal-plan-bounds/pull/29
+  cabal-plan-bounds = doJailbreak super.cabal-plan-bounds;
+
   # network < 3.2.8
   # bound only required when running under WINE: https://github.com/haskell/network/issues/604
   iserv-proxy = doJailbreak super.iserv-proxy;
