From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovimUtils.grammarToPlugin: add pname and version and derive name from them
Date: Thu, 15 Jan 2026 00:48:43 +0000
Message-ID: <479780.rc2692560053@nixpkgs.nixlore.dev>
In-Reply-To: <479780.rc2691836350@nixpkgs.nixlore.dev>
References: <479780@nixpkgs.nixlore.dev> <479780.rc2691836350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479780#discussion_r2692560053
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/neovim/utils.nix b/pkgs/applications/editors/neovim/utils.nix
> @@ -314,8 +314,10 @@ let
>        in
>  
>        (toVimPlugin (
> -        stdenv.mkDerivation {
> -          name = "nvim-treesitter-grammar-${name}";
> +        stdenv.mkDerivation (finalAttrs: {
> +          name = "${finalAttrs.pname}-${finalAttrs.version}";

> We should instead add support for pname to `toVimPlugin`

Applied patch.

> I am surprised that there is no function in `lib` for the `drv-name` variable.

Most just get it from the final drv which does the combining for us.
