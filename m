From: "Akshay Mankar" <axeman@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.changelog-d: Jailbreak to support latest deps
Date: Mon, 27 Jul 2026 12:35:54 +0000
Message-ID: <546290.patch.d6499c4e3cfd@nixpkgs.nixlore.dev>
In-Reply-To: <546290@nixpkgs.nixlore.dev>
References: <546290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546290/commits/d6499c4e3cfdde36da6417d47c319243b945bb8a
X-GitHub-Login: akshaymankar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index bf1fde25a5a4..32346b37b9a6 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -324,6 +324,10 @@ with haskellLib;
   # https://github.com/nomeata/cabal-plan-bounds/pull/29
   cabal-plan-bounds = doJailbreak super.cabal-plan-bounds;
 
+  # 2026-07-26: Allow Cabal-syntax 3.16, containers 0.8 and base 4.22.
+  # https://codeberg.org/fgaz/changelog-d/pulls/27
+  changelog-d = doJailbreak super.changelog-d;
+
   # network < 3.2.8
   # bound only required when running under WINE: https://github.com/haskell/network/issues/604
   iserv-proxy = doJailbreak super.iserv-proxy;
