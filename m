From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.kulala-nvim: fix
Date: Sat, 27 Dec 2025 04:16:22 +0000
Message-ID: <474451.rc2648854163@nixpkgs.nixlore.dev>
In-Reply-To: <474451.patch.4253df72399f@nixpkgs.nixlore.dev>
References: <474451@nixpkgs.nixlore.dev> <474451.patch.4253df72399f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474451#discussion_r2648854163
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -1558,21 +1559,37 @@ assertNoAdditions {
> [...]
> +      kulala-http-grammar = neovimUtils.grammarToPlugin (
> +        tree-sitter.buildGrammar {
> +          inherit (old) version src meta;
> +          language = "kulala_http";
> +          location = "lua/tree-sitter";
> +          generate = false;
> +        }
> +      );

This looks like what I had in my personal flake, completely forgot about upstreaming this thanks for handling it.
