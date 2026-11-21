From: "Mika Tammi" <mikatammi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 071/100] haskellPackages.rest-rewrite: allow QC >= 2.17
Date: Sat, 21 Nov 2026 12:32:31 +0000
Message-ID: <591265.patch.40ea6af0d3f2@nixpkgs.nixlore.dev>
In-Reply-To: <591265@nixpkgs.nixlore.dev>
References: <591265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591265/commits/40ea6af0d3f27b371815b77685621e0de0c39637
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
Signed-off-by: Mika Tammi <mikatammi@gmail.com>
---
 pkgs/development/haskell-modules/configuration-common.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 9a3f85b16cd9..6188f9e7ed1b 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -2917,6 +2917,13 @@ with haskellLib;
   optparse-applicative = doJailbreak super.optparse-applicative;
   # https://github.com/haskellari/strict/issues/52
   strict = doJailbreak super.strict;
+  # https://github.com/zgrannan/rest/pull/49
+  rest-rewrite = appendPatch (fetchpatch {
+    name = "rest-rewrite-quickcheck-2.17.patch";
+    url = "https://github.com/zgrannan/rest/commit/f4a513ac0a94d2a8b4bff2887542a39c1831315d.patch";
+    includes = [ "rest-rewrite.cabal" ];
+    hash = "sha256-a6k0pzUnggClwWLu9UW9bHwC0VQYVyLgHigHbsTf3Xc=";
+  }) super.rest-rewrite;
   # Fails to compile with QC 2.17
   # https://github.com/spl/dlist/issues/132
   dlist = dontCheck super.dlist;
