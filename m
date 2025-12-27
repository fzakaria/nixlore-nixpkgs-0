From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.kulala-nvim: fix
Date: Sat, 27 Dec 2025 06:03:05 +0000
Message-ID: <474451.rc2648904459@nixpkgs.nixlore.dev>
In-Reply-To: <474451.rc2648737779@nixpkgs.nixlore.dev>
References: <474451@nixpkgs.nixlore.dev> <474451.rc2648737779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474451#discussion_r2648904459
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -1558,21 +1559,37 @@ assertNoAdditions {
> [...]
> +          location = "lua/tree-sitter";
> +          generate = false;
> +        }
> +      );
> +    in
> +    {
> +      dependencies = with self; [
> +        nvim-treesitter

Alright, seems like it needs to be refactored properly upstream to not depend on `nvim-treesitter`. I think we can move forward with keeping it, for now.
