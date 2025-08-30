From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackage.linear-tests: disable flaky (?) test suite
Date: Sat, 30 Aug 2025 12:10:49 +0000
Message-ID: <438602.patch.fe9707ce7fbc@nixpkgs.nixlore.dev>
In-Reply-To: <438602@nixpkgs.nixlore.dev>
References: <438602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438602/commits/fe9707ce7fbc9cde647b2e15b6d9f123531c1292
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This looks like a badly designed property test suite which fails to
exclude values that can't exhibit correct behavior (NaN), but it could
also theoretically be a correctness issue. Haven't gotten a response from
upstream. Kicking the package a few times usually gets the test suite to
succeed, but I'm kind of sick of that game.
---
 pkgs/development/haskell-modules/configuration-common.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 527505634a33..ed2bc8df7e0a 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -2120,6 +2120,10 @@ with haskellLib;
   job = dontCheck super.job;
   scheduler = dontCheck super.scheduler;
 
+  # Flaky test suite
+  # https://github.com/minimapletinytools/linear-tests/issues/1
+  linear-tests = dontCheck super.linear-tests;
+
   # 2024-09-18: Make compatible with haskell-gi 0.26.10
   # https://github.com/owickstrom/gi-gtk-declarative/pull/118
   gi-gtk-declarative = warnAfterVersion "0.7.1" (
