From: "magicquark" <magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] monaspace: refactor variants into separate packages
Date: Sat, 25 Oct 2025 05:37:04 +0000
Message-ID: <452315.rc2462582978@nixpkgs.nixlore.dev>
In-Reply-To: <452315.patch.8c5e02a568ec@nixpkgs.nixlore.dev>
References: <452315@nixpkgs.nixlore.dev> <452315.patch.8c5e02a568ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452315#discussion_r2462582978
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/monaspace/package.nix b/pkgs/by-name/mo/monaspace/package.nix
> @@ -3,34 +3,9 @@
> [...]
> -    install -Dm644 webfonts/*.woff -t $woff/share/fonts/woff
> -    popd
> -
> -    runHook postInstall
> -  '';
> +let
> +  fonts = lib.importTOML ./fonts.toml;
> +  inherit (fonts) baseUrl;

This is only used for creating the `src` `url`, so it does not need to be at the top level. Other variables for creating the `url` are indexed, for example `fonts.version`.
```suggestion
```
