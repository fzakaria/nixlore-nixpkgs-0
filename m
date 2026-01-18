From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.nvim-treesitter: add parser and query dependencies
Date: Sun, 18 Jan 2026 15:33:43 +0000
Message-ID: <480516.rc2702508666@nixpkgs.nixlore.dev>
In-Reply-To: <480516.rc2702391867@nixpkgs.nixlore.dev>
References: <480516@nixpkgs.nixlore.dev> <480516.rc2702391867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480516#discussion_r2702508666
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/nvim-treesitter/overrides.nix b/pkgs/applications/editors/vim/plugins/nvim-treesitter/overrides.nix
> @@ -17,11 +17,17 @@ let
> [...]
>      vimUtils.toVimPlugin (
>        runCommand "nvim-treesitter-queries-${language}"
>          {
> -          passthru = { inherit language; };
> +          passthru = {
> +            inherit language;
> +          }
> +          // lib.optionalAttrs (requires != [ ]) { dependencies = requires; };

I kind of proposed to get rid of `lib.optionalAttrs` (setting dependencies to an empty list is the same as not setting them, as ultimately we do `x.dependencies or []`) to minimize the diff, but it's ok
