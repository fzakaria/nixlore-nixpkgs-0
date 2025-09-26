From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages: disable remaining dependents on libsoup_2_4
Date: Fri, 26 Sep 2025 11:47:28 +0000
Message-ID: <446325.patch.c54246a7906e@nixpkgs.nixlore.dev>
In-Reply-To: <446325@nixpkgs.nixlore.dev>
References: <446325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446325/commits/c54246a7906e34cda2afcc9703348780cb83494a
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix   | 6 ++++++
 .../haskell-modules/configuration-hackage2nix/main.yaml     | 4 ++--
 pkgs/development/haskell-modules/hackage-packages.nix       | 4 ++--
 3 files changed, 10 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 6610e0601ee9..35a7fbb1fb90 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1764,6 +1764,12 @@ with haskellLib;
     unmarkBroken
   ];
 
+  # Requires jsaddle-webkit2gtk to build outside of pkgsCross.ghcjs
+  # which requires a version of libsoup that's marked as insecure
+  reflex-dom = dontDistribute super.reflex-dom;
+  reflex-localize-dom = dontDistribute super.reflex-localize-dom;
+  trasa-reflex = dontDistribute super.trasa-reflex;
+
   # https://github.com/ghcjs/jsaddle/pull/160/
   jsaddle = appendPatch (fetchpatch {
     name = "fix-on-firefox.patch";
diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
index 6e6ea2343d64..815c0ce91b05 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
@@ -141,14 +141,12 @@ package-maintainers:
     - generics-sop
     - ghcjs-base
     - ghcjs-dom
-    - ghcjs-dom-hello
     - ghcjs-dom-javascript
     - ghcjs-dom-jsaddle
     - haveibeenpwned
     - jsaddle
     - jsaddle-clib
     - jsaddle-dom
-    - jsaddle-hello
     - jsaddle-warp
     - jsaddle-wkwebview
     - json-sop
@@ -929,7 +927,9 @@ dont-distribute-packages:
   - yices-painless
 
   # These packages don’t build because they use deprecated libsoup 2.4 versions.
+  - jsaddle-hello
   - jsaddle-webkit2gtk
+  - ghcjs-dom-hello
   - gi-javascriptcore4
   - gi-soup2
   - gi-webkit2
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index 564cf1cda741..22b77456b126 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -261842,7 +261842,7 @@ self: {
       ];
       description = "GHCJS DOM Hello World, an example package";
       license = lib.licenses.mit;
-      maintainers = [ lib.maintainers.alexfmpe ];
+      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -390510,7 +390510,7 @@ self: {
       ];
       description = "JSaddle Hello World, an example package";
       license = lib.licenses.mit;
-      maintainers = [ lib.maintainers.alexfmpe ];
+      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
