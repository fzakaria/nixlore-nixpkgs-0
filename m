From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.nvim-treesitter: master -> main update
Date: Mon, 29 Dec 2025 13:27:44 +0000
Message-ID: <470883.c3696518479@nixpkgs.nixlore.dev>
In-Reply-To: <470883@nixpkgs.nixlore.dev>
References: <470883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470883#issuecomment-3696518479
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > The parser and queries for Nix are still the same, I wouldn't consider it a blocker just because of performance issues that are unrelated to this update
>
> Even if it is unrelated to updating nvim-treesitter itself, the issue happens only after moving to the main branch. So this is a blocker; the performance regression makes working with relatively big Nix files painful.

Editing large Nix files like the generated vim plugins and Lua package sets has always been slow and painful for me - and I'm still using nvim-treesitter on nixpkgs-unstable.

I don't think the majority of Nix users will be spending a lot of time in large files like the generated ones in nixpkgs.
And there is a simple workaround: Just check the file size and don't enable syntax highlighting for large files:
```lua
local file_size = vim.fn.getfsize(file_path)
if file_size < 100 * 1024 then
  vim.treesitter.start()
end
```
Edit: Even without any Nix queries installed, I get really bad performance on `vim/plugins/generated.nix` as soon as I run `:lua vim.treesitter.start()` (using the `master` branch), but that's probably caused by a plugin or something in my config.

Edit2: Using neovim-unwrapped with just the nix parser and the queries on the rtp:

- highlights.scm -> No performance issues
- injections.scm -> Performance issues. So the next step is to bisect the injections queries...
