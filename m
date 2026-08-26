From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librechat: 0.8.6 -> 0.8.7
Date: Wed, 26 Aug 2026 22:59:23 +0000
Message-ID: <555143.rc3867364837@nixpkgs.nixlore.dev>
In-Reply-To: <555143.patch.cbf5c7866dbc@nixpkgs.nixlore.dev>
References: <555143@nixpkgs.nixlore.dev> <555143.patch.cbf5c7866dbc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555143#discussion_r3867364837
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/librechat/package.nix b/pkgs/by-name/li/librechat/package.nix
> @@ -61,7 +60,12 @@ buildNpmPackage (finalAttrs: {
> [...]
> -    patchShebangs client/node_modules
> +    patchShebangs $(find "$PWD" -type d -name node_modules -prune ! -path "$PWD/node_modules" -print)
> +  '';
> +
> +  preInstall = ''
> +    # not sure why this is something npm pack tries to keep
> +    rm -rf ./packages/data-schemas/node_modules/winston-transport/.nyc_output
>    '';

Note: I'm not sure about why this is being looked up, weirdly enough this is not a problem with `nodejs_22`, but we shouldn't downgrade just because of this.
