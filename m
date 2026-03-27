From: "Ai-Ya-Ya" <spg2500@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] haskellPackages.duckdb-simple: jailbreak
Date: Fri, 27 Mar 2026 15:39:56 +0000
Message-ID: <504135.patch.f2d7f9fe3475@nixpkgs.nixlore.dev>
In-Reply-To: <504135@nixpkgs.nixlore.dev>
References: <504135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504135/commits/f2d7f9fe3475ffc402fd5b94d5df0a00fc43cd2b
X-GitHub-Login: Ai-Ya-Ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

builds with latest version of quickcheck
---
 pkgs/development/haskell-modules/configuration-common.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index d40dd62eb0b5..7c75797b3f2b 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1977,6 +1977,8 @@ with haskellLib;
   # TODO: remove after PR https://github.com/Tritlo/duckdb-haskell/pull/9 is merged
   duckdb-ffi = dontCheck super.duckdb-ffi;
 
+  duckdb-simple = doJailbreak super.duckdb-simple;
+
   spacecookie = overrideCabal (old: {
     buildTools = (old.buildTools or [ ]) ++ [ pkgs.buildPackages.installShellFiles ];
     # let testsuite discover the resulting binary
