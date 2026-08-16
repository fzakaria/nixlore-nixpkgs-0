From: "MithicSpirit" <MithicSpirit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvim-treesitter/update.py: source from nvim-treesitter derivation
Date: Sun, 16 Aug 2026 01:36:12 +0000
Message-ID: <547258.rc3790688756@nixpkgs.nixlore.dev>
In-Reply-To: <547258.rc3785885996@nixpkgs.nixlore.dev>
References: <547258@nixpkgs.nixlore.dev> <547258.rc3785885996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547258#discussion_r3790688756
X-GitHub-Login: MithicSpirit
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

Are those printed to stdout or stderr? This only captures stdout.
EDIT: manpage says it's stderr, IMO that is fine.
