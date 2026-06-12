From: "Silvan Mosberger" <silvan.mosberger@moduscreate.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/13] treewide: Add requiresMaintainers where necessary
Date: Fri, 12 Jun 2026 23:05:35 +0000
Message-ID: <531180.patch.bdd2398a0712@nixpkgs.nixlore.dev>
In-Reply-To: <531180@nixpkgs.nixlore.dev>
References: <531180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531180/commits/bdd2398a0712a36ae396e2d1c0cdb75273363c82
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vim/plugins/cocPlugins.nix         | 12 ++++++++++--
 .../vim/plugins/nvim-treesitter/overrides.nix  | 17 +++++++++++++++--
 .../vim/plugins/utils/build-vim-plugin.nix     |  6 +++++-
 .../graphics/gimp/plugins/default.nix          | 11 +++++++++++
 .../rxvt-unicode-plugins/default.nix           | 18 +++++++++++++++++-
 pkgs/by-name/he/helix/package.nix              |  2 ++
 pkgs/by-name/hu/hunspell/dictionaries.nix      |  2 ++
 pkgs/by-name/in/influxdb2/package.nix          |  2 ++
 .../tr/tree-sitter/grammars/build-grammar.nix  |  5 +++++
 .../compilers/chicken/common/default.nix       |  2 ++
 .../haskell-modules/generic-builder.nix        |  6 +++++-
 .../lua-5/build-luarocks-package.nix           |  9 +++++++++
 .../libraries/aspell/dictionaries.nix          |  2 ++
 .../janestreet/janePackage_0_14.nix            |  2 ++
 .../janestreet/janePackage_0_15.nix            |  2 ++
 .../janestreet/janePackage_0_16.nix            |  2 ++
 .../janestreet/janePackage_0_17.nix            |  2 ++
 .../python-modules/spacy/models.nix            |  2 ++
 .../types-aiobotocore-packages/default.nix     |  2 ++
 .../ruby-modules/with-packages/default.nix     |  2 ++
 pkgs/misc/translatelocally-models/default.nix  |  2 ++
 .../web-apps/wordpress/packages/default.nix    |  2 ++
 pkgs/tools/package-management/akku/default.nix |  2 ++
 pkgs/tools/typesetting/tex/texlive/default.nix |  2 ++
 pkgs/top-level/unixtools.nix                   |  3 +++
 25 files changed, 112 insertions(+), 7 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/cocPlugins.nix b/pkgs/applications/editors/vim/plugins/cocPlugins.nix
index 035bc2fd1143..a461283f4899 100644
--- a/pkgs/applications/editors/vim/plugins/cocPlugins.nix
+++ b/pkgs/applications/editors/vim/plugins/cocPlugins.nix
@@ -54,13 +54,21 @@ lib.genAttrs cocPackages (
     cocPkg = pkgs.${pkg};
   in
   buildVimPlugin {
-    inherit (cocPkg) pname version meta;
+    inherit (cocPkg) pname version;
+    meta = cocPkg.meta // {
+      # TODO: Why?
+      requiresMaintainers = false;
+    };
     src = "${cocPkg}/lib/node_modules/${cocPkg.pname}";
   }
 )
 // {
   coc-nginx = buildVimPlugin {
-    inherit (coc-nginx) pname version meta;
+    inherit (coc-nginx) pname version;
+    meta = coc-nginx.meta // {
+      # TODO: Why?
+      requiresMaintainers = false;
+    };
     src = "${coc-nginx}/lib/node_modules/@yaegassy/coc-nginx";
   };
 }
diff --git a/pkgs/applications/editors/vim/plugins/nvim-treesitter/overrides.nix b/pkgs/applications/editors/vim/plugins/nvim-treesitter/overrides.nix
index 0fe8ca6d4bc1..5b1fc19ba1bc 100644
--- a/pkgs/applications/editors/vim/plugins/nvim-treesitter/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/nvim-treesitter/overrides.nix
@@ -38,7 +38,18 @@ let
             inherit language requires;
             isTreesitterQuery = true;
           };
-          meta.description = "Queries for ${language} from nvim-treesitter";
+          meta = {
+            description = "Queries for ${language} from nvim-treesitter";
+          }
+          // lib.optionalAttrs (pos.file == toString ./generated.nix) {
+            # vimPlugins.nvim-treesitter.withAllGrammars by default includes all plugins,
+            # and if .dependencies is evaluated it also causes all queries to be evaluated, so they always have a dependent,
+            # meaning we should really set hasNoMaintainersButDependents for the plugins that don't have a maintainer,
+            # but CI strictly requires the packages attribute be found somewhere if that attribute is set,
+            # which the withPlugins code of withAllGrammars doesn't trigger
+            # So we need to silence the maintainerless warning in another way, which is what requiresMaintainers is for
+            requiresMaintainers = false;
+          };
         }
         ''
           mkdir -p "$out/queries"
@@ -52,7 +63,9 @@ let
     );
 
   generated = callPackage ./generated.nix {
-    inherit (tree-sitter) buildGrammar;
+    buildGrammar = tree-sitter.buildGrammar.override {
+      generatedFile = ./generated.nix;
+    };
     inherit buildQueries;
   };
 
diff --git a/pkgs/applications/editors/vim/plugins/utils/build-vim-plugin.nix b/pkgs/applications/editors/vim/plugins/utils/build-vim-plugin.nix
index 40b4b88fd6b7..ed93d9ceb21c 100644
--- a/pkgs/applications/editors/vim/plugins/utils/build-vim-plugin.nix
+++ b/pkgs/applications/editors/vim/plugins/utils/build-vim-plugin.nix
@@ -52,7 +52,11 @@
           meta = {
             platforms = lib.platforms.all;
           }
-          // meta;
+          // meta
+          // lib.optionalAttrs (pos.file == toString ../generated.nix) {
+            # Because generated
+            requiresMaintainers = false;
+          };
         }
       );
     in
diff --git a/pkgs/applications/graphics/gimp/plugins/default.nix b/pkgs/applications/graphics/gimp/plugins/default.nix
index 9a22118e0eb8..1f4c4a3ba235 100644
--- a/pkgs/applications/graphics/gimp/plugins/default.nix
+++ b/pkgs/applications/graphics/gimp/plugins/default.nix
@@ -77,7 +77,18 @@ lib.makeScope pkgs.newScope (
             "PKG_CONFIG_GIMP_${pkgConfigMajorVersion}_0_GIMPDATADIR" =
               "${placeholder "out"}/${gimp.targetDataDir}";
           }
+
           // attrs.env or { };
+
+          meta = {
+            # gimp{2,3}-with-plugins by default includes all plugins, so they always have a dependent,
+            # meaning we should really set hasNoMaintainersButDependents for the plugins that don't have a maintainer,
+            # but CI strictly requires the packages attribute be found somewhere if that attribute is set,
+            # which the `attrValues gimpPlugins` used by gimp{2,3}-with plugins doesn't trigger..
+            # So we need to silence the maintainerless warning in another way, which is what requiresMaintainers is for
+            requiresMaintainers = false;
+          }
+          // attrs.meta or { };
         }
       );
 
diff --git a/pkgs/applications/terminal-emulators/rxvt-unicode-plugins/default.nix b/pkgs/applications/terminal-emulators/rxvt-unicode-plugins/default.nix
index 74bfbe83e91f..8d64c31d781e 100644
--- a/pkgs/applications/terminal-emulators/rxvt-unicode-plugins/default.nix
+++ b/pkgs/applications/terminal-emulators/rxvt-unicode-plugins/default.nix
@@ -1,5 +1,21 @@
 { callPackage }:
-
+let
+  _callPackage = callPackage;
+in
+let
+  callPackage =
+    file: args:
+    (_callPackage file args).overrideAttrs (old: {
+      # rxvt-unicode by default includes all plugins, so they always have a dependent,
+      # meaning we should really set hasNoMaintainersButDependents for the plugins that don't have a maintainer,
+      # but CI strictly requires the packages attribute be found somewhere if that attribute is set,
+      # which the `attrValues rxvt-unicode-plugins` used by rxvt-unicode doesn't trigger..
+      # So we need to silence the maintainerless warning in another way, which is what requiresMaintainers is for
+      meta = old.meta // {
+        requiresMaintainers = false;
+      };
+    });
+in
 {
   autocomplete-all-the-things = callPackage ./urxvt-autocomplete-all-the-things { };
 
diff --git a/pkgs/by-name/he/helix/package.nix b/pkgs/by-name/he/helix/package.nix
index d6d6d6c66c7c..a6d8a59f47aa 100644
--- a/pkgs/by-name/he/helix/package.nix
+++ b/pkgs/by-name/he/helix/package.nix
@@ -24,6 +24,8 @@ let
         {
           version = lib.sources.shortRev lockedGrammar.nurl.args.rev;
           src = (pkgs.${lockedGrammar.nurl.fetcher} lockedGrammar.nurl.args);
+          # TODO: Why not?
+          meta.requiresMaintainers = false;
         }
     ) prev;
 
diff --git a/pkgs/by-name/hu/hunspell/dictionaries.nix b/pkgs/by-name/hu/hunspell/dictionaries.nix
index 43f847289b72..26b966fe34d8 100644
--- a/pkgs/by-name/hu/hunspell/dictionaries.nix
+++ b/pkgs/by-name/hu/hunspell/dictionaries.nix
@@ -129,6 +129,8 @@ let
         description = "Hunspell dictionary for ${shortDescription} from LibreOffice";
         license = lib.licenses.lgpl3;
         platforms = lib.platforms.all;
+        # TODO: Why not?
+        requiresMaintainers = false;
       };
       nativeBuildInputs = [ unzip ];
       sourceRoot = ".";
diff --git a/pkgs/by-name/in/influxdb2/package.nix b/pkgs/by-name/in/influxdb2/package.nix
index f58b4bc7d3fa..a510d2753fb2 100644
--- a/pkgs/by-name/in/influxdb2/package.nix
+++ b/pkgs/by-name/in/influxdb2/package.nix
@@ -13,4 +13,6 @@ buildEnv {
     influxdb2-server
     influxdb2-cli
   ];
+  # TODO: Why not?
+  meta.requiresMaintainers = false;
 }
diff --git a/pkgs/by-name/tr/tree-sitter/grammars/build-grammar.nix b/pkgs/by-name/tr/tree-sitter/grammars/build-grammar.nix
index b16733cf7d15..084b471b8228 100644
--- a/pkgs/by-name/tr/tree-sitter/grammars/build-grammar.nix
+++ b/pkgs/by-name/tr/tree-sitter/grammars/build-grammar.nix
@@ -4,6 +4,7 @@
   tree-sitter,
   jq,
   lib,
+  generatedFile ? ./grammar-sources.nix,
 }:
 
 {
@@ -163,6 +164,10 @@ stdenv.mkDerivation (
     meta = {
       description = "Tree-sitter grammar for ${language}";
     }
+    // lib.optionalAttrs (pos.file == toString generatedFile) {
+      # Because these are generated
+      requiresMaintainers = false;
+    }
     // (lib.optionalAttrs (src ? meta.homepage) {
       homepage = src.meta.homepage;
     })
diff --git a/pkgs/development/compilers/chicken/common/default.nix b/pkgs/development/compilers/chicken/common/default.nix
index 5c37d51e15ec..b9be8e382c1e 100644
--- a/pkgs/development/compilers/chicken/common/default.nix
+++ b/pkgs/development/compilers/chicken/common/default.nix
@@ -128,6 +128,8 @@ makeScope {
               buildPlatformEgg = if isCross then eggSplices.selfBuildHost.${pname} else null;
               meta.homepage = "https://wiki.call-cc.org/eggref/${majorVersion}/${pname}";
               meta.description = synopsis;
+              # TODO: Why?
+              meta.requiresMaintainers = false;
               meta.license =
                 (
                   lib.licenses
diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
index 363303a57d21..7a30e8a128a6 100644
--- a/pkgs/development/haskell-modules/generic-builder.nix
+++ b/pkgs/development/haskell-modules/generic-builder.nix
@@ -1109,7 +1109,11 @@ lib.fix (
       // optionalAttrs (args ? hydraPlatforms) { inherit hydraPlatforms; }
       // optionalAttrs (args ? badPlatforms) { inherit badPlatforms; }
       // optionalAttrs (args ? changelog) { inherit changelog; }
-      // optionalAttrs (args ? mainProgram) { inherit mainProgram; };
+      // optionalAttrs (args ? mainProgram) { inherit mainProgram; }
+      // optionalAttrs (pos.file == toString ./hackage-packages.nix) {
+        # Because generated
+        requiresMaintainers = false;
+      };
 
     }
     // optionalAttrs (args ? sourceRoot) { inherit sourceRoot; }
diff --git a/pkgs/development/interpreters/lua-5/build-luarocks-package.nix b/pkgs/development/interpreters/lua-5/build-luarocks-package.nix
index 8209abaeced0..aaa178c3705f 100644
--- a/pkgs/development/interpreters/lua-5/build-luarocks-package.nix
+++ b/pkgs/development/interpreters/lua-5/build-luarocks-package.nix
@@ -255,6 +255,15 @@ let
           maintainers = (attrs.meta.maintainers or [ ]) ++ [ ];
           broken = disabled;
         }
+        //
+          lib.optionalAttrs
+            (
+              (builtins.unsafeGetAttrPos "pname" attrs).file == toString ../../lua-modules/generated-packages.nix
+            )
+            {
+              # Because generated
+              requiresMaintainers = false;
+            }
         // attrs.meta or { };
       }
     )
diff --git a/pkgs/development/libraries/aspell/dictionaries.nix b/pkgs/development/libraries/aspell/dictionaries.nix
index b28377f6dac1..bb5d515fe1f4 100644
--- a/pkgs/development/libraries/aspell/dictionaries.nix
+++ b/pkgs/development/libraries/aspell/dictionaries.nix
@@ -66,6 +66,8 @@ let
         meta = {
           description = "Aspell dictionary for ${fullName}";
           platforms = lib.platforms.all;
+          # TODO: Why?
+          requiresMaintainers = false;
         }
         // (args.meta or { });
       }
diff --git a/pkgs/development/ocaml-modules/janestreet/janePackage_0_14.nix b/pkgs/development/ocaml-modules/janestreet/janePackage_0_14.nix
index 159a09f453de..53d9be8bad9c 100644
--- a/pkgs/development/ocaml-modules/janestreet/janePackage_0_14.nix
+++ b/pkgs/development/ocaml-modules/janestreet/janePackage_0_14.nix
@@ -35,6 +35,8 @@ buildDunePackage (
     meta = {
       license = lib.licenses.mit;
       homepage = "https://github.com/janestreet/${pname}";
+      # TODO: Why?
+      requiresMaintainers = false;
     }
     // args.meta;
   }
diff --git a/pkgs/development/ocaml-modules/janestreet/janePackage_0_15.nix b/pkgs/development/ocaml-modules/janestreet/janePackage_0_15.nix
index 41985af2f52c..681bacec63f5 100644
--- a/pkgs/development/ocaml-modules/janestreet/janePackage_0_15.nix
+++ b/pkgs/development/ocaml-modules/janestreet/janePackage_0_15.nix
@@ -35,6 +35,8 @@ buildDunePackage (
     meta = {
       license = lib.licenses.mit;
       homepage = "https://github.com/janestreet/${pname}";
+      # TODO: Why?
+      requiresMaintainers = false;
     }
     // args.meta;
   }
diff --git a/pkgs/development/ocaml-modules/janestreet/janePackage_0_16.nix b/pkgs/development/ocaml-modules/janestreet/janePackage_0_16.nix
index 956605ceecf3..d4ec56b1cbe5 100644
--- a/pkgs/development/ocaml-modules/janestreet/janePackage_0_16.nix
+++ b/pkgs/development/ocaml-modules/janestreet/janePackage_0_16.nix
@@ -35,6 +35,8 @@ buildDunePackage (
     meta = {
       license = lib.licenses.mit;
       homepage = "https://github.com/janestreet/${pname}";
+      # TODO: Why?
+      requiresMaintainers = false;
     }
     // args.meta;
   }
diff --git a/pkgs/development/ocaml-modules/janestreet/janePackage_0_17.nix b/pkgs/development/ocaml-modules/janestreet/janePackage_0_17.nix
index d8d640979d65..808dbaf7b41a 100644
--- a/pkgs/development/ocaml-modules/janestreet/janePackage_0_17.nix
+++ b/pkgs/development/ocaml-modules/janestreet/janePackage_0_17.nix
@@ -34,6 +34,8 @@ buildDunePackage (
     meta = {
       license = lib.licenses.mit;
       homepage = "https://github.com/janestreet/${pname}";
+      # TODO: Why?
+      requiresMaintainers = false;
     }
     // args.meta;
   }
diff --git a/pkgs/development/python-modules/spacy/models.nix b/pkgs/development/python-modules/spacy/models.nix
index 4e9f5062fc05..615068ee460c 100644
--- a/pkgs/development/python-modules/spacy/models.nix
+++ b/pkgs/development/python-modules/spacy/models.nix
@@ -112,6 +112,8 @@ let
         description = "Models for the spaCy NLP library";
         homepage = "https://github.com/explosion/spacy-models";
         license = lib.licenses.${license};
+        # TODO: Why?
+        requiresMaintainers = false;
       };
     };
 
diff --git a/pkgs/development/python-modules/types-aiobotocore-packages/default.nix b/pkgs/development/python-modules/types-aiobotocore-packages/default.nix
index 4d1ec3be8e67..bf6fc78512d0 100644
--- a/pkgs/development/python-modules/types-aiobotocore-packages/default.nix
+++ b/pkgs/development/python-modules/types-aiobotocore-packages/default.nix
@@ -51,6 +51,8 @@ let
         homepage = "https://github.com/youtype/mypy_boto3_builder";
         license = lib.licenses.mit;
         maintainers = [ ];
+        # TODO: Why?
+        requiresMaintainers = false;
       };
     });
 in
diff --git a/pkgs/development/ruby-modules/with-packages/default.nix b/pkgs/development/ruby-modules/with-packages/default.nix
index 5f3d87aefb71..9ede3723879f 100644
--- a/pkgs/development/ruby-modules/with-packages/default.nix
+++ b/pkgs/development/ruby-modules/with-packages/default.nix
@@ -35,6 +35,8 @@ let
             {
               inherit ruby;
               gemName = name;
+              # TODO: Why?
+              meta.requiresMaintainers = false;
             }
             // initialAttrs
           );
diff --git a/pkgs/misc/translatelocally-models/default.nix b/pkgs/misc/translatelocally-models/default.nix
index ff448e043736..3564417e1fe1 100644
--- a/pkgs/misc/translatelocally-models/default.nix
+++ b/pkgs/misc/translatelocally-models/default.nix
@@ -42,6 +42,8 @@ let
         homepage = "https://translatelocally.com/";
         # https://github.com/browsermt/students/blob/master/LICENSE.md
         license = lib.licenses.cc-by-sa-40;
+        # TODO: We should still have a maintainer for the generation code
+        requiresMaintainers = false;
       };
     };
   allModelPkgs = lib.listToAttrs (map (withCodeAsKey mkModelPackage) modelSpecs);
diff --git a/pkgs/servers/web-apps/wordpress/packages/default.nix b/pkgs/servers/web-apps/wordpress/packages/default.nix
index 64019e8c7eb9..63ef26bc1767 100644
--- a/pkgs/servers/web-apps/wordpress/packages/default.nix
+++ b/pkgs/servers/web-apps/wordpress/packages/default.nix
@@ -198,6 +198,8 @@ let
               type = lib.removeSuffix "s" type;
               inherit pname data;
               license = sourceJson.${type}.${pname};
+              # TODO: Why not?
+              meta.requiresMaintainers = false;
             }
           ) pkgs
         )
diff --git a/pkgs/tools/package-management/akku/default.nix b/pkgs/tools/package-management/akku/default.nix
index 724d1dfd92a9..856537bea341 100644
--- a/pkgs/tools/package-management/akku/default.nix
+++ b/pkgs/tools/package-management/akku/default.nix
@@ -36,6 +36,8 @@ lib.makeScope newScope (self: rec {
           unpackPhase = "tar xf $src";
 
           meta = {
+            # TODO: Why not?
+            requiresMaintainers = false;
             license =
               let
                 stringToLicense =
diff --git a/pkgs/tools/typesetting/tex/texlive/default.nix b/pkgs/tools/typesetting/tex/texlive/default.nix
index f0b54c61d162..e8506965e025 100644
--- a/pkgs/tools/typesetting/tex/texlive/default.nix
+++ b/pkgs/tools/typesetting/tex/texlive/default.nix
@@ -230,6 +230,8 @@ let
       // {
         inherit mirrors pname;
         fixedHashes = fixedHashes."${pname}-${toString revision}${extraRevision}" or { };
+        # TODO: Why not?
+        requiresMaintainers = false;
       }
       // lib.optionalAttrs (args ? deps) {
         deps = map (n: texlive.pkgs.${n} or bin.${n}) (args.deps or [ ]);
diff --git a/pkgs/top-level/unixtools.nix b/pkgs/top-level/unixtools.nix
index 46c177d97b2f..0e2eb5927a6e 100644
--- a/pkgs/top-level/unixtools.nix
+++ b/pkgs/top-level/unixtools.nix
@@ -42,6 +42,7 @@ let
           priority = 10;
           platforms = platforms.${stdenv.hostPlatform.parsed.kernel.name} or platforms.all;
           inherit (provider.meta) license;
+          requiresMaintainers = false;
         };
         inherit (provider) version pname;
         passthru = {
@@ -274,6 +275,8 @@ let
       inherit paths pname version;
       meta = {
         license = lib.licenses.AND (lib.unique (lib.map (x: x.meta.license) paths));
+        # TODO: Why?
+        requiresMaintainers = false;
       };
     };
 
