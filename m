From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/21] haskellPackages.path: disable broken test suite
Date: Mon, 28 Jul 2025 23:02:19 +0000
Message-ID: <429212.patch.9bc3832f5a9e@nixpkgs.nixlore.dev>
In-Reply-To: <429212@nixpkgs.nixlore.dev>
References: <429212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429212/commits/9bc3832f5a9e5e55982e28e4ee43148e19a256f3
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index b1fe928cd946..ea57d0e936ea 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -3004,6 +3004,10 @@ with haskellLib;
   # 2025-04-09: jailbreak to allow tasty-quickcheck >= 0.11
   bzlib = warnAfterVersion "0.5.2.0" (doJailbreak super.bzlib);
 
+  # 2025-07-29: test suite "test" fails to build because of missing source files,
+  # fixed by https://github.com/commercialhaskell/path/pull/193
+  path = warnAfterVersion "0.9.6" (dontCheck super.path);
+
   inherit
     (lib.mapAttrs (
       _: pkg:
