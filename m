From: "n0099" <git@n0099.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] vscode-extensions.*: replace usages of `jq | sponge` for chaning the default value of extension config with package binary with the drv arg `defaultConfig` of `vscode-utils.buildVscodeMarketplaceExtension`
Date: Wed, 29 Apr 2026 15:00:21 +0000
Message-ID: <514753.patch.a95332976e52@nixpkgs.nixlore.dev>
In-Reply-To: <514753@nixpkgs.nixlore.dev>
References: <514753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514753/commits/a95332976e52a803ac5e81442c920ffdfecfdec0
X-GitHub-Login: n0099
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../extensions/azdavis.millet/default.nix     | 11 +------
 .../b4dm4n.vscode-nixpkgs-fmt/default.nix     | 11 +------
 .../extensions/biomejs.biome/default.nix      | 10 +++----
 .../editors/vscode/extensions/default.nix     | 24 ++++-----------
 .../elijah-potter.harper/default.nix          | 12 ++------
 .../eugleo.magic-racket/default.nix           | 15 +++-------
 .../foxundermoon.shell-format/default.nix     | 12 +-------
 .../jackmacwindows.craftos-pc/default.nix     | 30 +++++++------------
 .../extensions/jebbs.plantuml/default.nix     | 12 +-------
 .../kamadorueda.alejandra/default.nix         | 20 ++++---------
 .../mads-hartmann.bash-ide-vscode/default.nix | 17 +++--------
 .../vscode/extensions/mkhl.direnv/default.nix | 11 +------
 .../vscode/extensions/mkhl.shfmt/default.nix  |  7 +----
 .../myriad-dreamin.tinymist/default.nix       | 12 +-------
 .../oliver-ni.scheme-fmt/default.nix          |  6 +---
 .../extensions/prince781.vala/default.nix     | 12 +-------
 .../extensions/reditorsupport.r/default.nix   | 24 +++++++--------
 .../default.nix                               |  7 +----
 .../tecosaur.latex-utilities/default.nix      | 13 +-------
 .../tekumara.typos-vscode/default.nix         | 12 +-------
 .../timonwong.shellcheck/default.nix          | 11 +------
 .../default.nix                               |  7 +----
 .../ufo5260987423.magic-scheme/default.nix    | 11 ++++---
 .../extensions/yzane.markdown-pdf/default.nix | 10 +------
 24 files changed, 67 insertions(+), 250 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/azdavis.millet/default.nix b/pkgs/applications/editors/vscode/extensions/azdavis.millet/default.nix
index 370cd2ee9ec1..030da2c901f7 100644
--- a/pkgs/applications/editors/vscode/extensions/azdavis.millet/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/azdavis.millet/default.nix
@@ -1,7 +1,5 @@
 {
   lib,
-  jq,
-  moreutils,
   millet,
   vscode-utils,
 }:
@@ -13,14 +11,7 @@ vscode-utils.buildVscodeMarketplaceExtension {
     version = "0.15.2";
     hash = "sha256-mtI4IW+xBIuo11ctTIv5/6LOXVStD3YqSYkIQYJWqmo=";
   };
-  nativeBuildInputs = [
-    jq
-    moreutils
-  ];
-  postInstall = ''
-    cd "$out/$installPrefix"
-    jq '.contributes.configuration.properties."millet.server.path".default = "${millet}/bin/millet-ls"' package.json | sponge package.json
-  '';
+  defaultConfig."millet.server.path" = millet;
   meta = {
     description = "Standard ML support for VS Code";
     downloadPage = "https://marketplace.visualstudio.com/items?itemName=azdavis.millet";
diff --git a/pkgs/applications/editors/vscode/extensions/b4dm4n.vscode-nixpkgs-fmt/default.nix b/pkgs/applications/editors/vscode/extensions/b4dm4n.vscode-nixpkgs-fmt/default.nix
index 6edcaea67a7d..0fdbe13955a1 100644
--- a/pkgs/applications/editors/vscode/extensions/b4dm4n.vscode-nixpkgs-fmt/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/b4dm4n.vscode-nixpkgs-fmt/default.nix
@@ -1,8 +1,6 @@
 {
   vscode-utils,
-  jq,
   lib,
-  moreutils,
   nixpkgs-fmt,
 }:
 
@@ -13,14 +11,7 @@ vscode-utils.buildVscodeMarketplaceExtension {
     version = "0.0.1";
     hash = "sha256-vz2kU36B1xkLci2QwLpl/SBEhfSWltIDJ1r7SorHcr8=";
   };
-  nativeBuildInputs = [
-    jq
-    moreutils
-  ];
-  postInstall = ''
-    cd "$out/$installPrefix"
-    jq '.contributes.configuration.properties."nixpkgs-fmt.path".default = "${nixpkgs-fmt}/bin/nixpkgs-fmt"' package.json | sponge package.json
-  '';
+  defaultConfig."nixpkgs-fmt.path" = nixpkgs-fmt;
   meta = {
     license = lib.licenses.mit;
   };
diff --git a/pkgs/applications/editors/vscode/extensions/biomejs.biome/default.nix b/pkgs/applications/editors/vscode/extensions/biomejs.biome/default.nix
index dc01ed64560a..599bb823279f 100644
--- a/pkgs/applications/editors/vscode/extensions/biomejs.biome/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/biomejs.biome/default.nix
@@ -1,9 +1,7 @@
 {
   lib,
   vscode-utils,
-  jq,
   biome,
-  moreutils,
   vscode-extension-update-script,
 }:
 
@@ -15,10 +13,10 @@ vscode-utils.buildVscodeMarketplaceExtension {
     hash = "sha256-qd9/E1YkImondMzmRpjpO1uMvMAl30YFfi3rachDExs=";
   };
 
-  postInstall = ''
-    cd "$out/$installPrefix"
-    ${lib.getExe jq} '.contributes.configuration.properties."biome.lsp.bin".oneOf[0].default = "${lib.getExe biome}"' package.json | ${lib.getExe' moreutils "sponge"} package.json
-  '';
+  defaultConfig."biome.lsp.bin" = {
+    extraJqExpr = ".oneOf[0]";
+    value = biome;
+  };
 
   passthru.updateScript = vscode-extension-update-script {
     extraArgs = [ "--pre-release" ];
diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index b5c00ed6955e..1c95469ccd88 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -6,10 +6,8 @@
   config,
   fetchurl,
   jdk,
-  jq,
   lib,
   llvmPackages,
-  moreutils,
   protobuf,
   python3Packages,
   stdenv,
@@ -2821,20 +2819,12 @@ let
             hash = "sha256-wxjqyGIDnYML3jYugRTO+mf4tEC5aFj0SX5cB7GSnlQ=";
           };
 
-          nativeBuildInputs = [
-            jq
-            moreutils
-          ];
-
           buildInputs = [
             cfn-lint
             pydot
           ];
 
-          postInstall = ''
-            cd "$out/$installPrefix"
-            jq '.contributes.configuration.properties."cfnLint.path".default = "${cfn-lint}/bin/cfn-lint"' package.json | sponge package.json
-          '';
+          defaultConfig."cfnLint.path" = cfn-lint;
 
           meta = {
             description = "CloudFormation Linter IDE integration, autocompletion, and documentation";
@@ -5664,14 +5654,10 @@ let
           version = "0.5.5";
           sha256 = "sha256-Em+w3FyJLXrpVAe9N7zsHRoMcpvl+psmG1new7nA8iE=";
         };
-        nativeBuildInputs = [
-          jq
-          moreutils
-        ];
-        postInstall = ''
-          cd "$out/$installPrefix"
-          jq '.contributes.configuration.properties.protoc.properties.path.default = "${protobuf}/bin/protoc"' package.json | sponge package.json
-        '';
+        defaultConfig.protoc = {
+          extraJqExpr = ".properties.path";
+          value = protobuf;
+        };
         meta = {
           license = lib.licenses.mit;
         };
diff --git a/pkgs/applications/editors/vscode/extensions/elijah-potter.harper/default.nix b/pkgs/applications/editors/vscode/extensions/elijah-potter.harper/default.nix
index 20182bd1ffcd..2fe8f2e146b6 100644
--- a/pkgs/applications/editors/vscode/extensions/elijah-potter.harper/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/elijah-potter.harper/default.nix
@@ -2,9 +2,7 @@
   lib,
   vscode-utils,
   vscode-extension-update-script,
-  jq,
   harper,
-  moreutils,
   ...
 }:
 
@@ -21,16 +19,10 @@ vscode-utils.buildVscodeMarketplaceExtension {
     hash = "sha256-zANHyrwcpfSLsp32dohZPZjn/MzvKT/jJvxtvw7ovAU=";
   };
 
-  nativeBuildInputs = [
-    jq
-    moreutils
-  ];
+  defaultConfig."harper.path" = harper;
 
   postInstall = ''
-    cd "$out/$installPrefix"
-    jq '.contributes.configuration.properties."harper.path".default = "${lib.getExe harper}"' package.json | sponge package.json
-
-    rm ./bin/harper-ls
+    rm "$out/$installPrefix"/bin/harper-ls
   '';
 
   passthru.updateScript = vscode-extension-update-script { };
diff --git a/pkgs/applications/editors/vscode/extensions/eugleo.magic-racket/default.nix b/pkgs/applications/editors/vscode/extensions/eugleo.magic-racket/default.nix
index 023488b7fe94..8ec96f633831 100644
--- a/pkgs/applications/editors/vscode/extensions/eugleo.magic-racket/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/eugleo.magic-racket/default.nix
@@ -1,7 +1,5 @@
 {
   lib,
-  jq,
-  moreutils,
   racket,
   vscode-utils,
 }:
@@ -13,15 +11,10 @@ vscode-utils.buildVscodeMarketplaceExtension {
     version = "0.9.0";
     hash = "sha256-EpSSSYoVnXHgJKoqSuMf/fTnGxAVqmc+RfXE5/HZ/C0=";
   };
-  nativeBuildInputs = [
-    jq
-    moreutils
-  ];
-  postInstall = ''
-    cd "$out/$installPrefix"
-    jq '.contributes.configuration.properties."magicRacket.general.racketPath".default = "${racket}/bin/racket"' package.json | sponge package.json
-    jq '.contributes.configuration.properties."magicRacket.general.racoPath".default = "${racket}/bin/raco"' package.json | sponge package.json
-  '';
+  defaultConfig = {
+    "magicRacket.general.racketPath" = racket;
+    "magicRacket.general.racoPath" = lib.getExe' racket "raco";
+  };
   meta = {
     changelog = "https://marketplace.visualstudio.com/items/evzen-wybitul.magic-racket/changelog";
     description = "Best coding experience for Racket in VS Code";
diff --git a/pkgs/applications/editors/vscode/extensions/foxundermoon.shell-format/default.nix b/pkgs/applications/editors/vscode/extensions/foxundermoon.shell-format/default.nix
index 51824f34ff6e..1427db5a4f56 100644
--- a/pkgs/applications/editors/vscode/extensions/foxundermoon.shell-format/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/foxundermoon.shell-format/default.nix
@@ -1,7 +1,5 @@
 {
-  jq,
   lib,
-  moreutils,
   shfmt,
   vscode-utils,
 }:
@@ -14,15 +12,7 @@ vscode-utils.buildVscodeMarketplaceExtension {
     hash = "sha256-kfpRByJDcGY3W9+ELBzDOUMl06D/vyPlN//wPgQhByk=";
   };
 
-  nativeBuildInputs = [
-    jq
-    moreutils
-  ];
-
-  postInstall = ''
-    cd "$out/$installPrefix"
-    jq '.contributes.configuration.properties."shellformat.path".default = "${shfmt}/bin/shfmt"' package.json | sponge package.json
-  '';
+  defaultConfig."shellformat.path" = shfmt;
 
   meta = {
     downloadPage = "https://marketplace.visualstudio.com/items?itemName=foxundermoon.shell-format";
diff --git a/pkgs/applications/editors/vscode/extensions/jackmacwindows.craftos-pc/default.nix b/pkgs/applications/editors/vscode/extensions/jackmacwindows.craftos-pc/default.nix
index e2c8e46773d4..d4f20039380d 100644
--- a/pkgs/applications/editors/vscode/extensions/jackmacwindows.craftos-pc/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/jackmacwindows.craftos-pc/default.nix
@@ -1,9 +1,7 @@
 {
   vscode-utils,
   craftos-pc,
-  jq,
   lib,
-  moreutils,
 }:
 
 vscode-utils.buildVscodeMarketplaceExtension {
@@ -13,24 +11,16 @@ vscode-utils.buildVscodeMarketplaceExtension {
     version = "1.2.3";
     hash = "sha256-QoLMefSmownw9AEem0jx1+BF1bcolHYpiqyPKQNkdiQ=";
   };
-  nativeBuildInputs = [
-    jq
-    moreutils
-  ];
-  postInstall = ''
-    cd "$out/$installPrefix"
-
-    jq -e '
-      .contributes.configuration.properties."craftos-pc.executablePath.linux".default =
-        "${lib.meta.getExe craftos-pc}" |
-      .contributes.configuration.properties."craftos-pc.executablePath.mac".default =
-        "${lib.meta.getExe craftos-pc}" |
-      .contributes.configuration.properties."craftos-pc.executablePath.windows".default =
-        "${lib.meta.getExe craftos-pc}"
-    ' \
-    < package.json \
-    | sponge package.json
-  '';
+  defaultConfig =
+    lib.genAttrs
+      [
+        "craftos-pc.executablePath.linux"
+        "craftos-pc.executablePath.linux"
+        "craftos-pc.executablePath.windows"
+      ]
+      (_: {
+        value = craftos-pc;
+      });
   meta = {
     changelog = "https://marketplace.visualstudio.com/items/jackmacwindows.craftos-pc/changelog";
     description = "Visual Studio Code extension for opening a CraftOS-PC window";
diff --git a/pkgs/applications/editors/vscode/extensions/jebbs.plantuml/default.nix b/pkgs/applications/editors/vscode/extensions/jebbs.plantuml/default.nix
index bfdcf04fae9a..12b2b270556c 100644
--- a/pkgs/applications/editors/vscode/extensions/jebbs.plantuml/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/jebbs.plantuml/default.nix
@@ -2,8 +2,6 @@
   lib,
   vscode-utils,
   plantuml,
-  jq,
-  moreutils,
 }:
 
 vscode-utils.buildVscodeMarketplaceExtension {
@@ -13,15 +11,7 @@ vscode-utils.buildVscodeMarketplaceExtension {
     version = "2.18.1";
     hash = "sha256-o4FN/vUEK53ZLz5vAniUcnKDjWaKKH0oPZMbXVarDng=";
   };
-  nativeBuildInputs = [
-    jq
-    moreutils
-  ];
-  postInstall = ''
-    cd "$out/$installPrefix"
-    jq '.contributes.configuration.properties."plantuml.java".default = "${plantuml}/bin/plantuml"' package.json | sponge package.json
-  '';
-
+  defaultConfig."plantuml.java" = plantuml;
   meta = {
     description = "Visual Studio Code extension for supporting Rich PlantUML";
     downloadPage = "https://marketplace.visualstudio.com/items?itemName=jebbs.plantuml";
diff --git a/pkgs/applications/editors/vscode/extensions/kamadorueda.alejandra/default.nix b/pkgs/applications/editors/vscode/extensions/kamadorueda.alejandra/default.nix
index a9c07334c7b0..fc1823c74bc6 100644
--- a/pkgs/applications/editors/vscode/extensions/kamadorueda.alejandra/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/kamadorueda.alejandra/default.nix
@@ -1,9 +1,9 @@
 {
   alejandra,
-  jq,
   lib,
-  moreutils,
   vscode-utils,
+  jq,
+  moreutils,
 }:
 
 vscode-utils.buildVscodeMarketplaceExtension {
@@ -13,21 +13,13 @@ vscode-utils.buildVscodeMarketplaceExtension {
     version = "1.0.0";
     hash = "sha256-COlEjKhm8tK5XfOjrpVUDQ7x3JaOLiYoZ4MdwTL8ktk=";
   };
-  nativeBuildInputs = [
-    jq
-    moreutils
-  ];
+  defaultConfig."alejandra.program" = alejandra;
   postInstall = ''
     cd "$out/$installPrefix"
-
-    jq -e '
-      .contributes.configuration.properties."alejandra.program".default =
-        "${alejandra}/bin/alejandra" |
+    ${lib.getExe jq} -e '
       .contributes.configurationDefaults."alejandra.program" =
-        "${alejandra}/bin/alejandra"
-    ' \
-    < package.json \
-    | sponge package.json
+        "${lib.getExe alejandra}"
+    ' package.json | ${lib.getExe' moreutils "sponge"} package.json
   '';
   meta = {
     description = "Uncompromising Nix Code Formatter";
diff --git a/pkgs/applications/editors/vscode/extensions/mads-hartmann.bash-ide-vscode/default.nix b/pkgs/applications/editors/vscode/extensions/mads-hartmann.bash-ide-vscode/default.nix
index 9fb276fbc038..033e9d5bd95d 100644
--- a/pkgs/applications/editors/vscode/extensions/mads-hartmann.bash-ide-vscode/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/mads-hartmann.bash-ide-vscode/default.nix
@@ -1,8 +1,6 @@
 {
   lib,
   vscode-utils,
-  jq,
-  moreutils,
   shfmt,
   shellcheck,
 }:
@@ -14,17 +12,10 @@ vscode-utils.buildVscodeMarketplaceExtension {
     version = "1.43.2";
     hash = "sha256-dNSkfsp3o3ErFQrQjtoU9B8d9fz3tcyB5gSwt3S36F0=";
   };
-  nativeBuildInputs = [
-    jq
-    moreutils
-  ];
-  postInstall = ''
-    cd "$out/$installPrefix"
-    jq -e '
-      .contributes.configuration.properties."bashIde.shellcheckPath".default = "${lib.getExe shellcheck}" |
-      .contributes.configuration.properties."bashIde.shfmt.path".default = "${lib.getExe shfmt}"
-    ' package.json | sponge package.json
-  '';
+  defaultConfig = {
+    "bashIde.shellcheckPath" = shellcheck;
+    "bashIde.shfmt.path" = shfmt;
+  };
   meta = {
     license = lib.licenses.mit;
     maintainers = [ lib.maintainers.kamadorueda ];
diff --git a/pkgs/applications/editors/vscode/extensions/mkhl.direnv/default.nix b/pkgs/applications/editors/vscode/extensions/mkhl.direnv/default.nix
index 1eb24cbe4ae7..4b0b94901faa 100644
--- a/pkgs/applications/editors/vscode/extensions/mkhl.direnv/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/mkhl.direnv/default.nix
@@ -1,8 +1,6 @@
 {
   lib,
   vscode-utils,
-  jq,
-  moreutils,
   direnv,
 }:
 
@@ -13,14 +11,7 @@ vscode-utils.buildVscodeMarketplaceExtension {
     version = "0.17.0";
     hash = "sha256-9sFcfTMeLBGw2ET1snqQ6Uk//D/vcD9AVsZfnUNrWNg=";
   };
-  nativeBuildInputs = [
-    jq
-    moreutils
-  ];
-  postInstall = ''
-    cd "$out/$installPrefix"
-    jq -e '.contributes.configuration.properties."direnv.path.executable".default = "${lib.getExe direnv}"' package.json | sponge package.json
-  '';
+  defaultConfig."direnv.path.executable" = direnv;
   meta = {
     description = "direnv support for Visual Studio Code";
     license = lib.licenses.bsd0;
diff --git a/pkgs/applications/editors/vscode/extensions/mkhl.shfmt/default.nix b/pkgs/applications/editors/vscode/extensions/mkhl.shfmt/default.nix
index 678b3ec01d40..bfe350727843 100644
--- a/pkgs/applications/editors/vscode/extensions/mkhl.shfmt/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/mkhl.shfmt/default.nix
@@ -1,9 +1,7 @@
 {
   lib,
   vscode-utils,
-  jq,
   shfmt,
-  moreutils,
 }:
 vscode-utils.buildVscodeMarketplaceExtension {
   mktplcRef = {
@@ -13,10 +11,7 @@ vscode-utils.buildVscodeMarketplaceExtension {
     hash = "sha256-Mff3ZpxnLp/cEB17T0KGZ4GWG8jN4VxrfR/wIEi2ouM=";
   };
 
-  postInstall = ''
-    cd "$out/$installPrefix"
-    ${lib.getExe jq} '.contributes.configuration.properties."shfmt.executablePath".default = "${lib.getExe shfmt}"' package.json | ${lib.getExe' moreutils "sponge"} package.json
-  '';
+  defaultConfig."shfmt.executablePath" = shfmt;
 
   meta = {
     description = "Extension uses shfmt to provide a formatter for shell script documents";
diff --git a/pkgs/applications/editors/vscode/extensions/myriad-dreamin.tinymist/default.nix b/pkgs/applications/editors/vscode/extensions/myriad-dreamin.tinymist/default.nix
index ebb588b07dab..8ed388703c2f 100644
--- a/pkgs/applications/editors/vscode/extensions/myriad-dreamin.tinymist/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/myriad-dreamin.tinymist/default.nix
@@ -1,7 +1,5 @@
 {
-  jq,
   lib,
-  moreutils,
   tinymist,
   vscode-utils,
 }:
@@ -17,17 +15,9 @@ vscode-utils.buildVscodeMarketplaceExtension {
   __structuredAttrs = true;
   strictDeps = true;
 
-  nativeBuildInputs = [
-    jq
-    moreutils
-  ];
-
   buildInputs = [ tinymist ];
 
-  postInstall = ''
-    cd "$out/$installPrefix"
-    jq '.contributes.configuration.properties."tinymist.serverPath".default = "${lib.getExe tinymist}"' package.json | sponge package.json
-  '';
+  defaultConfig."tinymist.serverPath" = tinymist;
 
   meta = {
     changelog = "https://marketplace.visualstudio.com/items/myriad-dreamin.tinymist/changelog";
diff --git a/pkgs/applications/editors/vscode/extensions/oliver-ni.scheme-fmt/default.nix b/pkgs/applications/editors/vscode/extensions/oliver-ni.scheme-fmt/default.nix
index ddb82e6e514d..4e035c4cc713 100644
--- a/pkgs/applications/editors/vscode/extensions/oliver-ni.scheme-fmt/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/oliver-ni.scheme-fmt/default.nix
@@ -1,7 +1,6 @@
 {
   lib,
   vscode-utils,
-  buildPackages,
   python3,
 }:
 
@@ -13,10 +12,7 @@ vscode-utils.buildVscodeMarketplaceExtension {
     hash = "sha256-oTXy0Vjd0s7ZYZzr36ILQOJm4BW9Qd7y8fGbnhkaD1Y=";
   };
 
-  postInstall = ''
-    cd "$out/$installPrefix"
-    ${lib.getExe buildPackages.jq} '.contributes.configuration.properties."scheme-fmt.pythonPath".default = "${lib.getExe python3}"' package.json | ${lib.getExe' buildPackages.moreutils "sponge"} package.json
-  '';
+  defaultConfig."scheme-fmt.pythonPath" = python3;
 
   meta = {
     description = "Formats Scheme source code";
diff --git a/pkgs/applications/editors/vscode/extensions/prince781.vala/default.nix b/pkgs/applications/editors/vscode/extensions/prince781.vala/default.nix
index 3e503d521bac..c0ae23246448 100644
--- a/pkgs/applications/editors/vscode/extensions/prince781.vala/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/prince781.vala/default.nix
@@ -2,8 +2,6 @@
   lib,
   vala-language-server,
   vscode-utils,
-  jq,
-  moreutils,
 }:
 
 vscode-utils.buildVscodeMarketplaceExtension {
@@ -14,15 +12,7 @@ vscode-utils.buildVscodeMarketplaceExtension {
     hash = "sha256-LJJDKhwzbGznyiXeB8SYir3LOM7/quYhGae1m4X/s3M=";
   };
 
-  nativeBuildInputs = [
-    jq
-    moreutils
-  ];
-
-  postInstall = ''
-    cd "$out/$installPrefix"
-    jq '.contributes.configuration.properties."vala.languageServerPath".default = "${lib.getExe vala-language-server}"' package.json | sponge package.json
-  '';
+  defaultConfig."vala.languageServerPath" = vala-language-server;
 
   meta = {
     changelog = "https://marketplace.visualstudio.com/items/prince781.vala/changelog";
diff --git a/pkgs/applications/editors/vscode/extensions/reditorsupport.r/default.nix b/pkgs/applications/editors/vscode/extensions/reditorsupport.r/default.nix
index 961a8efbe59b..c75f1df07be6 100644
--- a/pkgs/applications/editors/vscode/extensions/reditorsupport.r/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/reditorsupport.r/default.nix
@@ -1,13 +1,12 @@
 {
   lib,
   vscode-utils,
-  jq,
-  moreutils,
   languageserver ? rPackages.languageserver,
   R,
   radian,
-
   rPackages,
+  jq,
+  moreutils,
 }:
 
 vscode-utils.buildVscodeMarketplaceExtension {
@@ -17,17 +16,18 @@ vscode-utils.buildVscodeMarketplaceExtension {
     version = "3.2.0";
     hash = "sha256-+/0drSLFq2lnUNIB1HMs4wwDLyImXU7+KyIOtDYe/R4=";
   };
-  nativeBuildInputs = [
-    jq
-    moreutils
-  ];
+  defaultConfig = {
+    "r.rpath.mac" = R;
+    "r.rpath.linux" = R;
+    "r.rterm.mac" = radian;
+    "r.rterm.linux" = radian;
+  };
   postInstall = ''
     cd "$out/$installPrefix"
-    jq '.contributes.configuration.properties."r.rpath.mac".default = "${lib.getExe' R "R"}"' package.json | sponge package.json
-    jq '.contributes.configuration.properties."r.rpath.linux".default = "${lib.getExe' R "R"}"' package.json | sponge package.json
-    jq '.contributes.configuration.properties."r.rterm.mac".default = "${lib.getExe radian}"' package.json | sponge package.json
-    jq '.contributes.configuration.properties."r.rterm.linux".default = "${lib.getExe radian}"' package.json | sponge package.json
-    jq '.contributes.configuration.properties."r.libPaths".default = [ "${languageserver}/library" ]' package.json | sponge package.json
+    ${lib.getExe jq} -e '
+      .contributes.configuration.properties."r.libPaths".default =
+        [ "${languageserver}/library" ]
+    ' package.json | ${lib.getExe' moreutils "sponge"} package.json
   '';
   meta = {
     changelog = "https://marketplace.visualstudio.com/items/REditorSupport.r/changelog";
diff --git a/pkgs/applications/editors/vscode/extensions/release-candidate.vscode-scheme-repl/default.nix b/pkgs/applications/editors/vscode/extensions/release-candidate.vscode-scheme-repl/default.nix
index 57c20ae695f7..11fb0e120de8 100644
--- a/pkgs/applications/editors/vscode/extensions/release-candidate.vscode-scheme-repl/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/release-candidate.vscode-scheme-repl/default.nix
@@ -1,9 +1,7 @@
 {
   lib,
   vscode-utils,
-  jq,
   chez,
-  moreutils,
 }:
 
 vscode-utils.buildVscodeMarketplaceExtension {
@@ -14,10 +12,7 @@ vscode-utils.buildVscodeMarketplaceExtension {
     hash = "sha256-Pfy0aJXq8I53o5mG4dfzyqsyLQX0bs+phBgN46yU/Yw=";
   };
 
-  postInstall = ''
-    cd "$out/$installPrefix"
-    ${lib.getExe jq} '.contributes.configuration.properties."chezScheme.schemePath" = "${lib.getExe' chez "scheme"}"' package.json | ${lib.getExe' moreutils "sponge"} package.json
-  '';
+  defaultConfig."chezScheme.schemePath" = chez;
 
   meta = {
     description = "Uses REPL for autocompletions and to evaluate expressions";
diff --git a/pkgs/applications/editors/vscode/extensions/tecosaur.latex-utilities/default.nix b/pkgs/applications/editors/vscode/extensions/tecosaur.latex-utilities/default.nix
index 61a582529ba2..2d248794646b 100644
--- a/pkgs/applications/editors/vscode/extensions/tecosaur.latex-utilities/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/tecosaur.latex-utilities/default.nix
@@ -1,8 +1,6 @@
 {
   lib,
   vscode-utils,
-  jq,
-  moreutils,
   texlivePackages,
 }:
 
@@ -14,18 +12,9 @@ vscode-utils.buildVscodeMarketplaceExtension (finalAttrs: {
     hash = "sha256-GsbHzFcN56UbcaqFN9s+6u/KjUBn8tmks2ihK0pg3Ds=";
   };
 
-  nativeBuildInputs = [
-    jq
-    moreutils
-  ];
-
   buildInputs = [ texlivePackages.texcount ];
 
-  postInstall = ''
-    cd "$out/$installPrefix"
-    echo -n ${finalAttrs.version} > VERSION
-    jq '.contributes.configuration.properties."latex-utilities.countWord.path".default = "${texlivePackages.texcount}/bin/texcount"' package.json | sponge package.json
-  '';
+  defaultConfig."latex-utilities.countWord.path" = texlivePackages.texcount;
 
   meta = {
     description = "Add-on to the Visual Studio Code extension LaTeX Workshop";
diff --git a/pkgs/applications/editors/vscode/extensions/tekumara.typos-vscode/default.nix b/pkgs/applications/editors/vscode/extensions/tekumara.typos-vscode/default.nix
index f4ea13eb179d..647f4054b172 100644
--- a/pkgs/applications/editors/vscode/extensions/tekumara.typos-vscode/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/tekumara.typos-vscode/default.nix
@@ -1,8 +1,6 @@
 {
   stdenv,
-  jq,
   lib,
-  moreutils,
   typos-lsp,
   vscode-utils,
   vscode-extension-update-script,
@@ -38,17 +36,9 @@ vscode-utils.buildVscodeMarketplaceExtension (finalAttrs: {
     inherit (extInfo) hash arch;
   };
 
-  nativeBuildInputs = [
-    jq
-    moreutils
-  ];
-
   buildInputs = [ typos-lsp ];
 
-  postInstall = ''
-    cd "$out/$installPrefix"
-    jq '.contributes.configuration.properties."typos.path".default = "${lib.getExe typos-lsp}"' package.json | sponge package.json
-  '';
+  defaultConfig."typos.path" = typos-lsp;
 
   passthru.updateScript = vscode-extension-update-script { };
 
diff --git a/pkgs/applications/editors/vscode/extensions/timonwong.shellcheck/default.nix b/pkgs/applications/editors/vscode/extensions/timonwong.shellcheck/default.nix
index 49ab89c5a409..dba3a33a7575 100644
--- a/pkgs/applications/editors/vscode/extensions/timonwong.shellcheck/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/timonwong.shellcheck/default.nix
@@ -1,7 +1,5 @@
 {
-  jq,
   lib,
-  moreutils,
   shellcheck,
   vscode-utils,
 }:
@@ -13,14 +11,7 @@ vscode-utils.buildVscodeMarketplaceExtension {
     version = "0.40.1";
     sha256 = "sha256-OFe7XZCoac31V1ZK75tpXmuCmyTdGzPxDo7fJkcUiV4=";
   };
-  nativeBuildInputs = [
-    jq
-    moreutils
-  ];
-  postInstall = ''
-    cd "$out/$installPrefix"
-    jq '.contributes.configuration.properties."shellcheck.executablePath".default = "${shellcheck}/bin/shellcheck"' package.json | sponge package.json
-  '';
+  defaultConfig."shellcheck.executablePath" = shellcheck;
   meta = {
     description = "Integrates ShellCheck into VS Code, a linter for Shell scripts";
     downloadPage = "https://marketplace.visualstudio.com/items?itemName=timonwong.shellcheck";
diff --git a/pkgs/applications/editors/vscode/extensions/tsyesika.guile-scheme-enhanced/default.nix b/pkgs/applications/editors/vscode/extensions/tsyesika.guile-scheme-enhanced/default.nix
index 6eb5479f9262..35755c29322b 100644
--- a/pkgs/applications/editors/vscode/extensions/tsyesika.guile-scheme-enhanced/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/tsyesika.guile-scheme-enhanced/default.nix
@@ -1,9 +1,7 @@
 {
   lib,
   vscode-utils,
-  jq,
   guile,
-  moreutils,
 }:
 
 vscode-utils.buildVscodeMarketplaceExtension {
@@ -14,10 +12,7 @@ vscode-utils.buildVscodeMarketplaceExtension {
     hash = "sha256-uoHYfbLeANHnMB7OgDQPfIIlNN7LgERS9zQfa+QIk0M=";
   };
 
-  postInstall = ''
-    cd "$out/$installPrefix"
-    ${lib.getExe jq} '.contributes.configuration.properties."guileScheme.guileREPLCommand".default = "${lib.getExe' guile "guile"}"' package.json | ${lib.getExe' moreutils "sponge"} package.json
-  '';
+  defaultConfig."guileScheme.guileREPLCommand" = "guile";
 
   meta = {
     description = "Better experience for working with scheme";
diff --git a/pkgs/applications/editors/vscode/extensions/ufo5260987423.magic-scheme/default.nix b/pkgs/applications/editors/vscode/extensions/ufo5260987423.magic-scheme/default.nix
index edac958c425a..660d1c682ad8 100644
--- a/pkgs/applications/editors/vscode/extensions/ufo5260987423.magic-scheme/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/ufo5260987423.magic-scheme/default.nix
@@ -1,11 +1,9 @@
 {
   lib,
   vscode-utils,
-  jq,
   akkuPackages,
   chez,
   akku,
-  moreutils,
 }:
 
 vscode-utils.buildVscodeMarketplaceExtension {
@@ -16,10 +14,11 @@ vscode-utils.buildVscodeMarketplaceExtension {
     hash = "sha256-pG1TfSXdpGXrS3SG28k/p3p2/kkUezhzAqRePp6k4wA=";
   };
 
-  postInstall = ''
-    cd "$out/$installPrefix"
-    ${lib.getExe jq} '.contributes.configuration.properties."magicScheme.scheme-langserver.serverPath".default = "${lib.getExe' akkuPackages.scheme-langserver "scheme-langserver"}" | .contributes.configuration.properties."magicScheme.scheme.path".default = "${lib.getExe' chez "scheme"}" | .contributes.configuration.properties."magicScheme.akku.path".default = "${lib.getExe akku}"' package.json | ${lib.getExe' moreutils "sponge"} package.json
-  '';
+  defaultConfig = {
+    "magicScheme.scheme-langserver.serverPath" = akkuPackages.scheme-langserver;
+    "magicScheme.scheme.path" = chez;
+    "magicScheme.akku.path" = akku;
+  };
 
   meta = {
     description = "Adds support for Scheme(r6rs standard)";
diff --git a/pkgs/applications/editors/vscode/extensions/yzane.markdown-pdf/default.nix b/pkgs/applications/editors/vscode/extensions/yzane.markdown-pdf/default.nix
index ec3b4c524bab..20da23c4835b 100644
--- a/pkgs/applications/editors/vscode/extensions/yzane.markdown-pdf/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/yzane.markdown-pdf/default.nix
@@ -1,8 +1,6 @@
 {
   lib,
   vscode-utils,
-  jq,
-  moreutils,
   ungoogled-chromium,
 }:
 
@@ -13,13 +11,7 @@ vscode-utils.buildVscodeMarketplaceExtension {
     version = "2.2.0";
     hash = "sha256-rhOSb2wmVdSEFErsgze/+EvKHhgBGRlt2L9AccxWCkE=";
   };
-  nativeBuildInputs = [
-    jq
-    moreutils
-  ];
-  postInstall = ''
-    jq '.contributes.configuration.properties."markdown-pdf.executablePath".default = "${lib.getExe ungoogled-chromium}"' $out/$installPrefix/package.json | sponge $out/$installPrefix/package.json
-  '';
+  defaultConfig."markdown-pdf.executablePath" = ungoogled-chromium;
   meta = {
     description = "Converts Markdown files to pdf, html, png or jpeg files";
     homepage = "https://github.com/yzane/vscode-markdown-pdf#readme";
