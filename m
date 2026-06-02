From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.diffview-plus-nvim: init at 0.34
Date: Tue, 02 Jun 2026 12:29:22 +0000
Message-ID: <524851.rc3341150152@nixpkgs.nixlore.dev>
In-Reply-To: <524851.patch.a290c16d9ad4@nixpkgs.nixlore.dev>
References: <524851@nixpkgs.nixlore.dev> <524851.patch.a290c16d9ad4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524851#discussion_r3341150152
X-GitHub-Login: PerchunPak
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

While the error message is similar, this issue was closed two years ago as fixed. In our case, the plugin just needs a call to the `setup` functions (which we don't support in tests)

```suggestion
      # attempt to index global 'DiffviewGlobal' (a nil value)
```
