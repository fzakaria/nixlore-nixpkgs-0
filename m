From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvim-treesitter/update.py: source from nvim-treesitter derivation
Date: Fri, 14 Aug 2026 17:25:21 +0000
Message-ID: <547258.rc3785885996@nixpkgs.nixlore.dev>
In-Reply-To: <547258.patch.b0d904be601a@nixpkgs.nixlore.dev>
References: <547258@nixpkgs.nixlore.dev> <547258.patch.b0d904be601a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547258#discussion_r3785885996
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/utils/update.py b/pkgs/applications/editors/vim/plugins/utils/update.py
> @@ -160,7 +161,13 @@ def update(self, args):
>          # TODO this should probably be skipped when running outside a nixpkgs checkout
>          if self.nvim_treesitter_updated:
>              print("updating nvim-treesitter grammars")
> -            generated = treesitter.update_grammars()
> +            nvim_treesitter_path = subprocess.check_output(
> +                ["nix-build", "-A", "vimPlugins.nvim-treesitter", "--no-out-link"],

By default, `nix-build` also outputs build logs, you need the `--no-build-output` argument
