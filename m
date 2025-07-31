From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 002/100] haskellPackages.path: disable broken test suite
Date: Thu, 31 Jul 2025 10:47:58 +0000
Message-ID: <429810.patch.78e96057b22a@nixpkgs.nixlore.dev>
In-Reply-To: <429810@nixpkgs.nixlore.dev>
References: <429810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429810/commits/78e96057b22a7d2236dfac5f8884620a459cfc89
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 0f76b58e1209..c901bbd655e0 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -3018,6 +3018,10 @@ with haskellLib;
   # 2025-04-09: jailbreak to allow tasty-quickcheck >= 0.11
   bzlib = warnAfterVersion "0.5.2.0" (doJailbreak super.bzlib);
 
+  # 2025-07-29: test suite "test" fails to build because of missing source files,
+  # fixed by https://github.com/commercialhaskell/path/pull/193
+  path = warnAfterVersion "0.9.6" (dontCheck super.path);
+
   inherit
     (lib.mapAttrs (
       _: pkg:
