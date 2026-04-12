From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] neovim: support per-plugin lua config
Date: Sun, 12 Apr 2026 15:34:55 +0000
Message-ID: <507984.rc3069668537@nixpkgs.nixlore.dev>
In-Reply-To: <507984.rc3067712575@nixpkgs.nixlore.dev>
References: <507984@nixpkgs.nixlore.dev> <507984.rc3067712575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507984#discussion_r3069668537
X-GitHub-Login: teto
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

good catch. Test was failing since I was using the wrong neovim. I've changed the test to add the neovim in the first argument to PATH to avoid this. Also added --headless to speed things up a bit. 
Added a message to explain why it fails otherwise it's quite cryptic. We should capture output from headless and display it back to user to make tests more userfrriendly. Will be for next time though
