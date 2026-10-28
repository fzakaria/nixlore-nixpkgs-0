From: "JuliusFreudenberger" <julius+git@jfreudenberger.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vscode-extensions.valentjn.vscode-ltex: drop
Date: Wed, 28 Oct 2026 17:32:51 +0000
Message-ID: <580149.patch.90905616022b@nixpkgs.nixlore.dev>
In-Reply-To: <580149@nixpkgs.nixlore.dev>
References: <580149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580149/commits/90905616022b7e4f75c551927aec4fd483d3643c
X-GitHub-Login: JuliusFreudenberger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Extension is unmaintained.
Replacement vscode-extensions.ltex-plus.vscode-ltex-plus is already packaged.
---
 .../editors/vscode/extensions/default.nix     | 36 -------------------
 1 file changed, 36 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index 3b1c1fb56e8a..e0d7fbdbfd31 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -5052,42 +5052,6 @@ let
 
       vadimcn.vscode-lldb = callPackage ./vadimcn.vscode-lldb { };
 
-      valentjn.vscode-ltex = vscode-utils.buildVscodeMarketplaceExtension rec {
-        mktplcRef = {
-          name = "vscode-ltex";
-          publisher = "valentjn";
-          version = "13.1.0";
-        };
-
-        vsix = fetchurl {
-          name = "${mktplcRef.publisher}-${mktplcRef.name}.vsix";
-          url = "https://github.com/valentjn/vscode-ltex/releases/download/${mktplcRef.version}/vscode-ltex-${mktplcRef.version}-offline-linux-x64.vsix";
-          sha256 = "1nlrijjwc35n1xgb5lgnr4yvlgfcxd0vdj93ip8lv2xi8x1ni5f6";
-        };
-
-        nativeBuildInputs = [
-          jq
-          moreutils
-        ];
-
-        buildInputs = [ jdk ];
-
-        postInstall = ''
-          cd "$out/$installPrefix"
-          jq '.contributes.configuration.properties."ltex.java.path".default = "${jdk}"' package.json | sponge package.json
-
-          # drop the bundled JDK (unpatched, stale CA keystore); ltex-ls runs on jdk
-          rm -r lib/ltex-ls-*/jdk-*
-          substituteInPlace lib/ltex-ls-*/bin/ltex-ls lib/ltex-ls-*/bin/ltex-cli \
-            --replace-fail '"$BASEDIR"/jdk-11.0.12+7' '${jdk}'
-        '';
-
-        meta = {
-          license = lib.licenses.mpl20;
-          maintainers = [ ];
-        };
-      };
-
       viktorqvarfordt.vscode-pitch-black-theme = buildVscodeMarketplaceExtension {
         mktplcRef = {
           name = "vscode-pitch-black-theme";
