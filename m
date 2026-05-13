From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vscode-utils.buildVscode{,Marketplace}Extension: add drv arg `defaultConfig` for setting the default value of a extension config to a package's `meta.mainProgram` or arbitary value
Date: Wed, 13 May 2026 11:21:39 +0000
Message-ID: <514753.rc3233728910@nixpkgs.nixlore.dev>
In-Reply-To: <514753.patch.a95332976e52@nixpkgs.nixlore.dev>
References: <514753@nixpkgs.nixlore.dev> <514753.patch.a95332976e52@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514753#discussion_r3233728910
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/tsyesika.guile-scheme-enhanced/default.nix b/pkgs/applications/editors/vscode/extensions/tsyesika.guile-scheme-enhanced/default.nix
> @@ -14,10 +12,7 @@ vscode-utils.buildVscodeMarketplaceExtension {
>      hash = "sha256-uoHYfbLeANHnMB7OgDQPfIIlNN7LgERS9zQfa+QIk0M=";
>    };
>  
> -  postInstall = ''
> -    cd "$out/$installPrefix"
> -    ${lib.getExe jq} '.contributes.configuration.properties."guileScheme.guileREPLCommand".default = "${lib.getExe' guile "guile"}"' package.json | ${lib.getExe' moreutils "sponge"} package.json
> -  '';
> +  executableConfig."guileScheme.guileREPLCommand".package = guile;

`guile` doesn't have `meta.mainProgram` either.
