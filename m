From: "sterni" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] haskellPackages.text-builder: allow quickcheck-instances >= 0.4
Date: Mon, 23 Nov 2026 12:55:06 +0000
Message-ID: <592112.patch.a25dcab5a863@nixpkgs.nixlore.dev>
In-Reply-To: <592112@nixpkgs.nixlore.dev>
References: <592112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592112/commits/a25dcab5a863de88fec4c31daefc4101f3b2c4d2
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index a755fc2bf71a..2fe12a388f9b 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1697,6 +1697,10 @@ with haskellLib;
   # Stale constraint on quickcheck-instances < 0.4
   servant = warnAfterVersion "0.20.3.0" (doJailbreak super.servant);
 
+  # Allow quickcheck-instances >= 0.4
+  # https://github.com/nikita-volkov/text-builder/issues/6
+  text-builder = doJailbreak super.text-builder;
+
   # 2026-06-29: allow doctest 0.25
   # https://github.com/sellout/yaya/issues/91
   yaya = doJailbreak super.yaya;
