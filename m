From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 061/100] pandoc: update test suite for skylighting-format-blaze-html >= 0.1.2
Date: Mon, 23 Feb 2026 22:20:21 +0000
Message-ID: <493468.patch.81800aeeda3e@nixpkgs.nixlore.dev>
In-Reply-To: <493468@nixpkgs.nixlore.dev>
References: <493468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493468/commits/81800aeeda3eeb321c956530f78afc5f355a146a
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/haskell-modules/configuration-common.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 053d77ac9d0c..72f81ad75852 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -856,13 +856,20 @@ with haskellLib;
   ];
 
   pandoc = appendPatches [
-    # Adjust text fixtures for djot >= 0.1.2.3, patch extracted from unrelated change.
+    # Adjust test fixtures for djot >= 0.1.2.3, patch extracted from unrelated change.
     (pkgs.fetchpatch {
       name = "pandoc-djot-0.1.2.3.patch";
       url = "https://github.com/jgm/pandoc/commit/643712ca70b924c0edcc059699aa1ee42234be34.patch";
       hash = "sha256-khDkb1PzC0fTaWTq3T04UvgoI+XefOJMaTV1d3Du8BU=";
       includes = [ "test/djot-reader.native" ];
     })
+    # Adjust tests for skylighting-format-blaze-html >= 0.1.2
+    (pkgs.fetchpatch {
+      name = "pandoc-skylighting-format-blaze-html-0.1.2.patch";
+      url = "https://github.com/jgm/pandoc/commit/cab682ba58f2eb7e940d1af508e196ff6b1c1112.patch";
+      hash = "sha256-lpddKGa8xs+Lhi62HhBgV04fUq2kkippA1xX2/b2ukM=";
+      includes = [ "test/Tests/Writers/HTML.hs" ];
+    })
   ] super.pandoc;
 
   # Too strict upper bound on data-default-class (< 0.2)
