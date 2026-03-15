From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/19] haskellPackages.lzlib: disable test suite due to missing test files
Date: Sun, 15 Mar 2026 12:55:42 +0000
Message-ID: <500056.patch.dbf36e490383@nixpkgs.nixlore.dev>
In-Reply-To: <500056@nixpkgs.nixlore.dev>
References: <500056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500056/commits/dbf36e4903838275ad10b7a26f83dfa1c7e66b16
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 72786786a8c5..7b4e159215e0 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -3083,6 +3083,10 @@ with haskellLib;
   # 2025-04-09: jailbreak to allow tasty-quickcheck >= 0.11
   bzlib = warnAfterVersion "0.5.2.0" (doJailbreak super.bzlib);
 
+  # Missing test files in sdist
+  # https://github.com/vmchale/lzlib/issues/1
+  lzlib = dontCheck super.lzlib;
+
   # 2025-07-29: test suite "test" fails to build because of missing source files,
   # fixed by https://github.com/commercialhaskell/path/pull/193
   path = warnAfterVersion "0.9.6" (dontCheck super.path);
