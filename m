From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.kulala-nvim: fix
Date: Sat, 27 Dec 2025 11:06:31 +0000
Message-ID: <474451.rc2649087173@nixpkgs.nixlore.dev>
In-Reply-To: <474451.rc2648737779@nixpkgs.nixlore.dev>
References: <474451@nixpkgs.nixlore.dev> <474451.rc2648737779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474451#discussion_r2649087173
X-GitHub-Login: PerchunPak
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

> Actually, don't we return early with current patch before calling those two functions so they never get the queries added to rtp? Or am I overthinking it?

Yes, this PR specifically skips all interactions with nvim-treesitter, as those won't work with Nix. So kulala does no longer depend on nvim-treesitter
