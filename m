From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.go-nvim: add guihua-lua to dependencies
Date: Wed, 07 Jan 2026 12:22:54 +0000
Message-ID: <477519.rc2668226420@nixpkgs.nixlore.dev>
In-Reply-To: <477519.rc2668143243@nixpkgs.nixlore.dev>
References: <477519@nixpkgs.nixlore.dev> <477519.rc2668143243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477519#discussion_r2668226420
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -1399,6 +1402,17 @@ assertNoAdditions {
> [...]
>    };
>  
> +  guihua-lua = super.guihua-lua.overrideAttrs {
> +    dependencies = with self; [
> +      nvim-treesitter
> +    ];
> +    nvimSkipModules = [
> +      # libfzy-linux-x86_64.so: cannot open shared object file: No such file or directory

The same `nvimSkipModules` used to be in go-nvim, so I didn't look at it too closely. Anyway, packaged the binary as well. Although I am sure this can be done much cleaner somehow
