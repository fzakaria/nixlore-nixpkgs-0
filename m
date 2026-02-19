From: "stefanboere" <stefanboere@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] neovim: set provider configuration to initrc
Date: Thu, 19 Feb 2026 13:51:34 +0000
Message-ID: <487390.c3927446851@nixpkgs.nixlore.dev>
In-Reply-To: <487390@nixpkgs.nixlore.dev>
References: <487390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487390#issuecomment-3927446851
X-GitHub-Login: stefanboere
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change breaks my config because the `vim.g.python3_host_prog` refers to incorrect path. 

Contents of the file `/nix/store/8y45ym4ab9kbcam4vz4j83xfxkx9jf95-init.lua`:

```
vim.g.node_host_prog='/nix/store/8y45ym4ab9kbcam4vz4j83xfxkx9jf95-init.lua/bin/nvim-node';vim.g.loaded_perl_provider=0;vim.g.loaded_python_provider=0;vim.g.python3_host_prog='/nix/store/8y45ym4ab9kbcam4vz4j83xfxkx9jf95-init.lua/bin/nvim-python3';vim.g.loaded_ruby_provider=0
vim.cmd.source "/nix/store/m3nif8y02vkll3hcml4cz9rnm1zdk98v-init.vim"
```

But it should refer to the neovim store path itself, not the `init.lua` store path. So the file `nix/store/8y45ym4ab9kbcam4vz4j83xfxkx9jf95-init.lua/bin/nvim-python3` does not exist. 

So now in neovim I get the error 'E319: No "python3" provider found.'
