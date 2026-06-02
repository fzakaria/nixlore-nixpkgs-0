From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.diffview-plus-nvim: init at 0.34
Date: Tue, 02 Jun 2026 13:08:54 +0000
Message-ID: <524851.rc3341397048@nixpkgs.nixlore.dev>
In-Reply-To: <524851.rc3341150152@nixpkgs.nixlore.dev>
References: <524851@nixpkgs.nixlore.dev> <524851.rc3341150152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524851#discussion_r3341397048
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -1366,6 +1366,51 @@ assertNoAdditions {
>      };
>    });
>  
> +  diffview-plus-nvim = super.diffview-plus-nvim.overrideAttrs (old: {
> +    dependencies = [ self.plenary-nvim ];
> +
> +    nvimSkipModules = [
> +      # https://github.com/sindrets/diffview.nvim/issues/498

sry for mentioning this as it's unrelated to nixpkgs but the topic triggers me: `setup` is an antipattern that prevents the plugin from working out of the box (see https://mrcjkb.dev/posts/2023-08-22-setup.html for more details, or `:h lua-plugin-keymaps`) as shown here. I hope both plugins and even the fork can solve this @dlyongemallo
