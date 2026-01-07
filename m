From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.go-nvim: add guihua-lua to dependencies
Date: Wed, 07 Jan 2026 20:21:36 +0000
Message-ID: <477519.rc2669959515@nixpkgs.nixlore.dev>
In-Reply-To: <477519.patch.b07fb014ea5b@nixpkgs.nixlore.dev>
References: <477519@nixpkgs.nixlore.dev> <477519.patch.b07fb014ea5b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477519#discussion_r2669959515
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -1399,6 +1402,25 @@ assertNoAdditions {
> [...]
> +    dependencies = [ self.nvim-treesitter ];
> +
> +    buildPhase = ''
> +      runHook preBuild
> +
> +      pushd lua/fzy
> +      make
> +      popd

I liked it more how @khaneliman did it. Much better than separating it into its own derivation and having a lot of boilerplate

https://github.com/NixOS/nixpkgs/pull/477806#discussion_r2669448978
