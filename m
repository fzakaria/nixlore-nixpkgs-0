From: "sindrets" <sindrets@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.diffview-plus-nvim: init at 0.34
Date: Tue, 02 Jun 2026 14:06:12 +0000
Message-ID: <524851.rc3341798989@nixpkgs.nixlore.dev>
In-Reply-To: <524851.rc3341150152@nixpkgs.nixlore.dev>
References: <524851@nixpkgs.nixlore.dev> <524851.rc3341150152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524851#discussion_r3341798989
X-GitHub-Login: sindrets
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

@teto Save your frustration, friend. The plugin works as intended without calling `setup()`. And it's been like that for as long as I can remember.
```console
$ # run in a dir with a git repo to see its file-history in diffview
$ nvim --clean -n -u <(cat <<'EOF'
lua <<EOC
local root = vim.fn.stdpath("run") .. "/nvim/diffview.nvim"
local plugin_dir = root .. "/plugins"
vim.fn.mkdir(plugin_dir, "p")
for _, name in ipairs({ "config", "data", "state", "cache" }) do
  vim.env[("XDG_%s_HOME"):format(name:upper())] = root .. "/" .. name
end
local plugins = {
  { "nvim-web-devicons", url = "https://github.com/nvim-tree/nvim-web-devicons.git" },
  { "diffview.nvim", url = "https://github.com/sindrets/diffview.nvim.git" },
}
for _, spec in ipairs(plugins) do
  local install_path = plugin_dir .. "/" .. spec[1]
  if vim.fn.isdirectory(install_path) ~= 1 then
    print(string.format("Installing '%s'...", spec[1]))
    vim.fn.system({ "git", "clone", "--depth=1", spec.url, install_path })
  end
  vim.opt.runtimepath:append(install_path)
end
vim.opt.termguicolors = true
vim.schedule(function() vim.cmd("DiffviewFileHistory") end)
EOC
EOF
)
```
