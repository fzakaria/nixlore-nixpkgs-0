From: "Ai-Ya-Ya" <spg2500@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 043/100] haskellPackages.dataframe-persistent: jailbreak
Date: Mon, 23 Feb 2026 22:20:03 +0000
Message-ID: <493468.patch.ade72069e8cb@nixpkgs.nixlore.dev>
In-Reply-To: <493468@nixpkgs.nixlore.dev>
References: <493468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493468/commits/ade72069e8cbb7db28078ba164722027a0d038eb
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- jailbreak: too strict bounds on dataframe >= 0.4
- dontCheck: test uses function in dataframe not exposed on 0.3.3.6
(likely a function later exposed on 0.4)
---
 pkgs/development/haskell-modules/configuration-common.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index fbcf6ae3f11c..e19a6dfe00be 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -2034,6 +2034,12 @@ with haskellLib;
   # https://github.com/obsidiansystems/database-id/issues/1
   database-id-class = doJailbreak super.database-id-class;
 
+  # TODO: when (likely in 25.x) Stackage bumps random to 1.3, review
+  dataframe-persistent = lib.pipe super.dataframe-persistent [
+    doJailbreak # 2026-01-23: too strict bounds on dataframe >= 0.4
+    dontCheck # 2026-01-23: test uses dataframe function not exported in 0.3.3.6
+  ];
+
   # 2026-01-23: too strict bounds on random >= 1.3
   # TODO: when (likely in 25.x) Stackage bumps random to 1.3, unpin
   ihaskell-dataframe = doJailbreak super.ihaskell-dataframe;
