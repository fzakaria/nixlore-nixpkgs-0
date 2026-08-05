From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.nlua: keep the full shebang
Date: Wed, 05 Aug 2026 10:59:22 +0000
Message-ID: <549290.rc3720000848@nixpkgs.nixlore.dev>
In-Reply-To: <549290.rc3717483917@nixpkgs.nixlore.dev>
References: <549290@nixpkgs.nixlore.dev> <549290.rc3717483917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549290#discussion_r3720000848
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lua-modules/overrides.nix b/pkgs/development/lua-modules/overrides.nix
> @@ -939,7 +939,7 @@ in
>  
>      # patchShebang removes the nvim in nlua's shebang so we hardcode one
>      postFixup = ''
> -      sed -i -e "1 s|.*|#\!${coreutils}/bin/env -S ${neovim-unwrapped}/bin/nvim -l|" "$out/bin/nlua"
> +      sed -i -e "1 s|.*nvim|#\!${coreutils}/bin/env -S ${neovim-unwrapped}/bin/nvim|" "$out/bin/nlua"

good idea
