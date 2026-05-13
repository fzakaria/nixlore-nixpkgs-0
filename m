From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vscode-utils.buildVscode{,Marketplace}Extension: add drv arg `defaultConfig` for setting the default value of a extension config to a package's `meta.mainProgram` or arbitary value
Date: Wed, 13 May 2026 11:22:00 +0000
Message-ID: <514753.rc3233731187@nixpkgs.nixlore.dev>
In-Reply-To: <514753.patch.a95332976e52@nixpkgs.nixlore.dev>
References: <514753@nixpkgs.nixlore.dev> <514753.patch.a95332976e52@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514753#discussion_r3233731187
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/ufo5260987423.magic-scheme/default.nix b/pkgs/applications/editors/vscode/extensions/ufo5260987423.magic-scheme/default.nix
> @@ -16,10 +14,11 @@ vscode-utils.buildVscodeMarketplaceExtension {
> [...]
>    };
>  
> -  postInstall = ''
> -    cd "$out/$installPrefix"
> -    ${lib.getExe jq} '.contributes.configuration.properties."magicScheme.scheme-langserver.serverPath".default = "${lib.getExe' akkuPackages.scheme-langserver "scheme-langserver"}" | .contributes.configuration.properties."magicScheme.scheme.path".default = "${lib.getExe' chez "scheme"}" | .contributes.configuration.properties."magicScheme.akku.path".default = "${lib.getExe akku}"' package.json | ${lib.getExe' moreutils "sponge"} package.json
> -  '';
> +  executableConfig = {
> +    "magicScheme.scheme-langserver.serverPath".package = akkuPackages.scheme-langserver;

Same goes for `akkuPackages.scheme-langserver`.
