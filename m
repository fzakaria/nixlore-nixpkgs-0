From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] neovim: support per-plugin lua config
Date: Sat, 11 Apr 2026 06:51:59 +0000
Message-ID: <507984.rc3067712575@nixpkgs.nixlore.dev>
In-Reply-To: <507984.patch.c9baf8b27b3e@nixpkgs.nixlore.dev>
References: <507984@nixpkgs.nixlore.dev> <507984.patch.c9baf8b27b3e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507984#discussion_r3067712575
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/neovim/tests/default.nix b/pkgs/applications/editors/neovim/tests/default.nix
> @@ -418,7 +421,11 @@ pkgs.lib.recurseIntoAttrs rec {
> [...]
>    inherit nvim_with_rocks_nvim;
>    rocks_install_plenary = runTest nvim_with_rocks_nvim ''
> -    ${nvim_with_rocks_nvim}/bin/nvim -V3log.txt -i NONE +'Rocks install plenary.nvim' +quit! -e
> +    ${nvim_with_rocks_nvim}/bin/nvim -V3rocks-log.txt -i NONE +'Rocks install plenary.nvim' +quit! -e
> +  '';
> +
> +  can_load_lua_config = runTest nvim_with_plugins ''
> +    ${nvim_with_rocks_nvim}/bin/nvim -V3lua-config-log.txt -i NONE -c 'lua print(vim.g.nixpkgs_test_value)' +quit! -e

question: Can `print` can also print `nil` without failing?

suggestion: If you want to assert that the value is set and ensure Nvim exits with a non-zero exit code if it isn't, I would suggest something along the lines of:

```suggestion
    ${nvim_with_rocks_nvim}/bin/nvim -V3lua-config-log.txt -i NONE -c 'lua if vim.g.nixpkgs_test_value ~= 42 then os.exit(1) end' +quit! -e
```
