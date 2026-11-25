From: "n0099" <n0099@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vscode-utils.buildVscode{,Marketplace}Extension: add drv arg `defaultConfig` for setting the default value of a extension config to a package's `meta.mainProgram` or arbitary value
Date: Wed, 25 Nov 2026 21:42:53 +0000
Message-ID: <514753.c7175443980@nixpkgs.nixlore.dev>
In-Reply-To: <514753@nixpkgs.nixlore.dev>
References: <514753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514753#issuecomment-7175443980
X-GitHub-Login: n0099
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Merge conflicts resolved in https://github.com/NixOS/nixpkgs/compare/e539f24006540dc9a6eda94af4f8c6356fcd6a43...38bd500eeaae18dc5c27b5f7d1f537c34dec0983
- `chrischinchilla.vscode-pandoc` was migrated to find executable from `$PATH` in #549024 as part of #548951
- `valentjn.vscode-ltex` was dropped in 004877f56699cdff624b1be495b3a3f00201862d of #580126
```sh
$ git range-diff cfbadd1fda93028a0e94112be0d3efc46732f739^..e539f24006540dc9a6eda94af4f8c6356fcd6a43 f93c2d66b9dc54c66aedf92e653f9df7f0c44c7c^..38bd500eeaae18dc5c27b5f7d1f537c34dec0983
1:  cfbadd1fda93 = 1:  f93c2d66b9dc vscode-utils.buildVscode{,Marketplace}Extension: add drv arg `executableConfig` to change the default value of extension config to package's `meta.mainProgram`
2:  c61ec55a5b48 ! 2:  313815920810 vscode-extensions.*: replace using `jq | sponge` to change the default value of extension config with package binary to drv arg `executableConfig` of `vscode-utils.buildVscodeMarketplaceExtension`
    @@ pkgs/applications/editors/vscode/extensions/biomejs.biome/default.nix
      }:
      
     @@ pkgs/applications/editors/vscode/extensions/biomejs.biome/default.nix: vscode-utils.buildVscodeMarketplaceExtension {
    -     hash = "sha256-6FRrVKDY+E9wuqgeNKArgGn4PDp5ViJsdCPjjwBGbGI=";
    +     hash = "sha256-qd9/E1YkImondMzmRpjpO1uMvMAl30YFfi3rachDExs=";
        };
      
     -  postInstall = ''
    @@ pkgs/applications/editors/vscode/extensions/biomejs.biome/default.nix: vscode-ut
        passthru.updateScript = vscode-extension-update-script {
          extraArgs = [ "--pre-release" ];
     
    - ## pkgs/applications/editors/vscode/extensions/chrischinchilla.vscode-pandoc/default.nix ##
    -@@
    - {
    -   lib,
    -   vscode-utils,
    --  jq,
    --  moreutils,
    -   pandoc,
    - }:
    - 
    -@@ pkgs/applications/editors/vscode/extensions/chrischinchilla.vscode-pandoc/default.nix: vscode-utils.buildVscodeMarketplaceExtension {
    -     version = "0.7.3";
    -     hash = "sha256-TGkNYA96mzFtUoM+XPKXJ/AM+hbiLc6Lvk5YDxFUwcI=";
    -   };
    --  nativeBuildInputs = [
    --    jq
    --    moreutils
    --  ];
    --  postInstall = ''
    --    jq '.contributes.configuration.properties."pandoc.executable".default = "${lib.getExe pandoc}"' $out/$installPrefix/package.json | sponge $out/$installPrefix/package.json
    --  '';
    -+  executableConfig."pandoc.executable".package = pandoc;
    -   meta = {
    -     description = "Converts Markdown files to pdf, docx, or html files using pandoc";
    -     homepage = "https://github.com/ChrisChinchilla/vscode-pandoc#readme";
    -
      ## pkgs/applications/editors/vscode/extensions/default.nix ##
     @@
        config,
    @@ pkgs/applications/editors/vscode/extensions/default.nix
        python3Packages,
        stdenv,
     @@ pkgs/applications/editors/vscode/extensions/default.nix: let
    -             hash = "sha256-83hvz4nqpOxou5tFmiXyuUgWjRnTrOu42R+pRJdNbwU=";
    +             hash = "sha256-wxjqyGIDnYML3jYugRTO+mf4tEC5aFj0SX5cB7GSnlQ=";
                };
      
     -          nativeBuildInputs = [
    @@ pkgs/applications/editors/vscode/extensions/default.nix: let
      
                meta = {
                  description = "CloudFormation Linter IDE integration, autocompletion, and documentation";
    -@@ pkgs/applications/editors/vscode/extensions/default.nix: let
    -           sha256 = "1nlrijjwc35n1xgb5lgnr4yvlgfcxd0vdj93ip8lv2xi8x1ni5f6";
    -         };
    - 
    --        nativeBuildInputs = [
    --          jq
    --          moreutils
    --        ];
    --
    -         buildInputs = [ jdk ];
    - 
    --        postInstall = ''
    --          cd "$out/$installPrefix"
    --          jq '.contributes.configuration.properties."ltex.java.path".default = "${jdk}"' package.json | sponge package.json
    --        '';
    -+        executableConfig."ltex.java.path".package = jdk;
    - 
    -         meta = {
    -           license = lib.licenses.mpl20;
     @@ pkgs/applications/editors/vscode/extensions/default.nix: let
                version = "0.5.5";
                sha256 = "sha256-Em+w3FyJLXrpVAe9N7zsHRoMcpvl+psmG1new7nA8iE=";
    @@ pkgs/applications/editors/vscode/extensions/elijah-potter.harper/default.nix
      }:
      
     @@ pkgs/applications/editors/vscode/extensions/elijah-potter.harper/default.nix: vscode-utils.buildVscodeMarketplaceExtension {
    -     hash = "sha256-/brjx/yY4JLLboI6dLwF/eyX7yhRyMlohhGNFGIrm54=";
    +     hash = "sha256-zANHyrwcpfSLsp32dohZPZjn/MzvKT/jJvxtvw7ovAU=";
        };
      
     -  nativeBuildInputs = [
    @@ pkgs/applications/editors/vscode/extensions/eugleo.magic-racket/default.nix
        vscode-utils,
      }:
     @@ pkgs/applications/editors/vscode/extensions/eugleo.magic-racket/default.nix: vscode-utils.buildVscodeMarketplaceExtension {
    -     version = "0.8.0";
    -     hash = "sha256-yWmJFLXktsJDEDwHO8ZCXQBTw8j5bOv6TXEOO/V8mZs=";
    +     version = "0.9.0";
    +     hash = "sha256-EpSSSYoVnXHgJKoqSuMf/fTnGxAVqmc+RfXE5/HZ/C0=";
        };
     -  nativeBuildInputs = [
     -    jq
    @@ pkgs/applications/editors/vscode/extensions/mads-hartmann.bash-ide-vscode/defaul
        shellcheck,
      }:
     @@ pkgs/applications/editors/vscode/extensions/mads-hartmann.bash-ide-vscode/default.nix: vscode-utils.buildVscodeMarketplaceExtension {
    -     version = "1.43.0";
    -     hash = "sha256-IpJCzoYZ+L39HqBts487E00RfVnZhLa9wUYs2FIV9pQ=";
    +     version = "1.43.2";
    +     hash = "sha256-dNSkfsp3o3ErFQrQjtoU9B8d9fz3tcyB5gSwt3S36F0=";
        };
     -  nativeBuildInputs = [
     -    jq
    @@ pkgs/applications/editors/vscode/extensions/reditorsupport.r/default.nix
      
      vscode-utils.buildVscodeMarketplaceExtension {
     @@ pkgs/applications/editors/vscode/extensions/reditorsupport.r/default.nix: vscode-utils.buildVscodeMarketplaceExtension {
    -     version = "2.8.8";
    -     hash = "sha256-mt2bes7aHcAHLMngSLW/zI3kSIzNKALqX+g0UXo84uI=";
    +     version = "3.2.0";
    +     hash = "sha256-+/0drSLFq2lnUNIB1HMs4wwDLyImXU7+KyIOtDYe/R4=";
        };
     -  nativeBuildInputs = [
     -    jq
    @@ pkgs/applications/editors/vscode/extensions/timonwong.shellcheck/default.nix
        vscode-utils,
      }:
     @@ pkgs/applications/editors/vscode/extensions/timonwong.shellcheck/default.nix: vscode-utils.buildVscodeMarketplaceExtension {
    -     version = "0.39.5";
    -     sha256 = "sha256-8f9LGmNE8ilPYZmbJpmmAx9DkKJXbQzAia11rM3wTec=";
    +     version = "0.40.1";
    +     sha256 = "sha256-OFe7XZCoac31V1ZK75tpXmuCmyTdGzPxDo7fJkcUiV4=";
        };
     -  nativeBuildInputs = [
     -    jq
    @@ pkgs/applications/editors/vscode/extensions/ufo5260987423.magic-scheme/default.n
      
      vscode-utils.buildVscodeMarketplaceExtension {
     @@ pkgs/applications/editors/vscode/extensions/ufo5260987423.magic-scheme/default.nix: vscode-utils.buildVscodeMarketplaceExtension {
    -     hash = "sha256-ibEdsw/ulr+cagB90uALDbSsQV18dPULANCdnjPvhuI=";
    +     hash = "sha256-pG1TfSXdpGXrS3SG28k/p3p2/kkUezhzAqRePp6k4wA=";
        };
      
     -  postInstall = ''
    @@ pkgs/applications/editors/vscode/extensions/yzane.markdown-pdf/default.nix
      }:
      
     @@ pkgs/applications/editors/vscode/extensions/yzane.markdown-pdf/default.nix: vscode-utils.buildVscodeMarketplaceExtension {
    -     version = "2.1.0";
    -     hash = "sha256-3N4de2jgLbBlDGouFU7XoH4ElL9En9+2ZprMqoL03/E=";
    +     version = "2.2.0";
    +     hash = "sha256-rhOSb2wmVdSEFErsgze/+EvKHhgBGRlt2L9AccxWCkE=";
        };
     -  nativeBuildInputs = [
     -    jq
3:  cca1dbd1e8dc ! 3:  a1fbaa119d70 vscode-utils.buildVscodeExtension: fix cross-compilation with `lib.getExe` Taken from 8378af45ea1d67233ad82885a799cc909d63a34c of #519759
    @@ Metadata
     
      ## Commit message ##
         vscode-utils.buildVscodeExtension: fix cross-compilation with `lib.getExe`
    -    Taken from 8378af45ea1d67233ad82885a799cc909d63a34c of #519759
    +    Taken from 8378af45ea1d67233ad82885a799cc909d63a34c of https://redirect.github.com/NixOS/nixpkgs/pull/519759
     
         Co-Authored-By: Weijia Wang <9713184+wegank@users.noreply.github.com>
     
4:  e539f2400654 ! 4:  38bd500eeaae vscode-extensions.{hashicorp.terraform,kamadorueda.alejandra,reditorsupport.r}: fix cross-compilation with `lib.getExe` Taken from bd36a617cbbb8e03342a322bbcca3490f26b2481 of #519759
    @@ Metadata
     
      ## Commit message ##
         vscode-extensions.{hashicorp.terraform,kamadorueda.alejandra,reditorsupport.r}: fix cross-compilation with `lib.getExe`
    -    Taken from bd36a617cbbb8e03342a322bbcca3490f26b2481 of #519759
    +    Taken from bd36a617cbbb8e03342a322bbcca3490f26b2481 of https://redirect.github.com/NixOS/nixpkgs/pull/519759
     
         Co-Authored-By: Weijia Wang <9713184+wegank@users.noreply.github.com>
     
```
