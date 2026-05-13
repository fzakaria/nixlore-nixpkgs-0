From: "n0099" <n0099@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vscode-utils.buildVscode{,Marketplace}Extension: add drv arg `defaultConfig` for setting the default value of a extension config to a package's `meta.mainProgram` or arbitary value
Date: Wed, 13 May 2026 11:08:49 +0000
Message-ID: <514753.rc3233652035@nixpkgs.nixlore.dev>
In-Reply-To: <514753.rc3233280279@nixpkgs.nixlore.dev>
References: <514753@nixpkgs.nixlore.dev> <514753.rc3233280279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514753#discussion_r3233652035
X-GitHub-Login: n0099
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/tecosaur.latex-utilities/default.nix b/pkgs/applications/editors/vscode/extensions/tecosaur.latex-utilities/default.nix
> @@ -14,18 +12,9 @@ vscode-utils.buildVscodeMarketplaceExtension (finalAttrs: {
> [...]
>    buildInputs = [ texlivePackages.texcount ];
>  
> -  postInstall = ''
> -    cd "$out/$installPrefix"
> -    echo -n ${finalAttrs.version} > VERSION
> -    jq '.contributes.configuration.properties."latex-utilities.countWord.path".default = "${texlivePackages.texcount}/bin/texcount"' package.json | sponge package.json
> -  '';
> +  executableConfig."latex-utilities.countWord.path".package = texlivePackages.texcount;

Seems to be line 48515 of https://github.com/NixOS/nixpkgs/blob/be3ccd5c030f3a2e7abca44c2f6f5b56a936f0c9/pkgs/tools/typesetting/tex/texlive/tlpdb.nix#L48515
