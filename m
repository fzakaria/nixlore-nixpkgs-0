From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] haskellPackages.glualint: drop obsolete override
Date: Sun, 21 Sep 2025 12:11:52 +0000
Message-ID: <444945.patch.5c1fc170f40a@nixpkgs.nixlore.dev>
In-Reply-To: <444945@nixpkgs.nixlore.dev>
References: <444945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444945/commits/5c1fc170f40a4c02833a1b249ab50b72c86a8a91
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue has been resolved in the last two releases, however glualint
is still transitively broken by
<https://github.com/UU-ComputerScience/uuagc/issues/20>.
---
 pkgs/development/haskell-modules/configuration-common.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 7f0a21756c22..deaf3665a9f8 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -635,10 +635,6 @@ with haskellLib;
   # check requires mysql server
   mysql-simple = dontCheck super.mysql-simple;
 
-  # Test data missing
-  # https://github.com/FPtje/GLuaFixer/issues/165
-  glualint = dontCheck super.glualint;
-
   # Hackage tarball only includes what is supported by `cabal install git-annex`,
   # but we want e.g. completions as well. See
   # https://web.archive.org/web/20160724083703/https://git-annex.branchable.com/bugs/bash_completion_file_is_missing_in_the_6.20160527_tarball_on_hackage/
