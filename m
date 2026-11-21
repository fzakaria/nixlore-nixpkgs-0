From: "sterni" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 044/100] haskellPackages.servant: allow quickcheck-instances >= 0.4
Date: Sat, 21 Nov 2026 12:32:04 +0000
Message-ID: <591265.patch.0e29e31d7e07@nixpkgs.nixlore.dev>
In-Reply-To: <591265@nixpkgs.nixlore.dev>
References: <591265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591265/commits/0e29e31d7e07ad871a6d5e82930e29088324c068
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 56b0cb8014bb..a755fc2bf71a 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1694,6 +1694,9 @@ with haskellLib;
   servant-auth-server = doJailbreak super.servant-auth-server;
   servant-openapi3 = doJailbreak super.servant-openapi3;
 
+  # Stale constraint on quickcheck-instances < 0.4
+  servant = warnAfterVersion "0.20.3.0" (doJailbreak super.servant);
+
   # 2026-06-29: allow doctest 0.25
   # https://github.com/sellout/yaya/issues/91
   yaya = doJailbreak super.yaya;
