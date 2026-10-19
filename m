From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] luaPackages: update on 2026-10-19
Date: Mon, 19 Oct 2026 15:51:56 +0000
Message-ID: <574101.rc4315919999@nixpkgs.nixlore.dev>
In-Reply-To: <574101.patch.bbd68d38ae70@nixpkgs.nixlore.dev>
References: <574101@nixpkgs.nixlore.dev> <574101.patch.bbd68d38ae70@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574101#discussion_r4315919999
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lua-modules/overrides.nix b/pkgs/development/lua-modules/overrides.nix
> @@ -1143,6 +1135,12 @@ in
>    };
>  
>    rocks-nvim = prev.rocks-nvim.overrideAttrs (oa: {
> +    # Inserting keys during pairs() traversal can omit the WARN log level.
> +    postPatch = (oa.postPatch or "") + ''
> +      substituteInPlace lua/rocks/log.lua \
> +        --replace-fail 'pairs(log_levels)' 'pairs(vim.log.levels)'

@mrcjkb considering I copied rocks' logger into avante.nvim and had this report https://github.com/avante-corp/avante.nvim/pull/3273, the same fix might be worth applying to rocks.nvim
