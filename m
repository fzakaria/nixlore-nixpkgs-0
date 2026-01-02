From: "Elias-Graf" <Elias-Graf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.nvim-treesitter-legacy: init
Date: Fri, 02 Jan 2026 16:32:02 +0000
Message-ID: <472119.c3705733337@nixpkgs.nixlore.dev>
In-Reply-To: <472119@nixpkgs.nixlore.dev>
References: <472119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472119#issuecomment-3705733337
X-GitHub-Login: Elias-Graf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# Update:

Ah it appears that I need to switch:

```diff
-          require('nvim-treesitter.configs').setup { highlight = { enable = true } }
+          require('nvim-treesitter').setup { highlight = { enable = true } }
```

As described in: https://github.com/nvim-treesitter/nvim-treesitter/discussions/7901#discussioncomment-13293044.

At least I don't get an error at startup now, I haven't done any further testing.

PS:

Maybe also relevant: https://github.com/nvim-lua/kickstart.nvim/issues/1732#issuecomment-3409100884?

---

Sorry for intruding your pull request, I started getting:

```
Error detected while processing /home/elias/.config/nvim/init.lua:
E5113: Error while calling lua chunk: /home/elias/.config/nvim/init.lua:227: module 'nvim-treesitter.configs' not found:
        no field package.preload['nvim-treesitter.configs']
        no file '/nix/store/ppkk2jsl4yahrm0bwrlggkaki826x6q6-luajit2.1-nvim-web-devicons-0.100-1/share/lua/5.1/nvim-treesitter/configs.lua'
        no file '/nix/store/8p012cx5h66v6s3664fav3cgkn3mqnp5-luajit-2.1.1741730670/share/lua/5.1/nvim-treesitter/configs.lua'
        no file '/nix/store/kbgkach2vy5wwx25iq3nq4wvawpr0wvq-luajit2.1-plenary.nvim-scm-1/share/lua/5.1/nvim-treesitter/configs.lua'
        no file '/nix/store/kbgkach2vy5wwx25iq3nq4wvawpr0wvq-luajit2.1-plenary.nvim-scm-1/share/lua/5.1/nvim-treesitter/configs/init.lua'
        no file '/nix/store/s16704aclkb8ksqfjz86ymfylm7ks7cq-luajit2.1-luassert-1.9.0-1/share/lua/5.1/nvim-treesitter/configs.lua'
        no file '/nix/store/s16704aclkb8ksqfjz86ymfylm7ks7cq-luajit2.1-luassert-1.9.0-1/share/lua/5.1/nvim-treesitter/configs/init.lua'
        no file '/nix/store/6mqd7avxcvy7b4yk375ippqyswyc3jzp-luajit2.1-say-1.4.1-3/share/lua/5.1/nvim-treesitter/configs.lua'
        no file '/nix/store/6mqd7avxcvy7b4yk375ippqyswyc3jzp-luajit2.1-say-1.4.1-3/share/lua/5.1/nvim-treesitter/configs/init.lua'
        no file './nvim-treesitter/configs.so'
        no file '/usr/local/lib/lua/5.1/nvim-treesitter/configs.so'
        no file '/nix/store/8p012cx5h66v6s3664fav3cgkn3mqnp5-luajit-2.1.1741730670/lib/lua/5.1/nvim-treesitter/configs.so'
        no file '/usr/local/lib/lua/5.1/loadall.so'
        no file './nvim-treesitter.so'
        no file '/usr/local/lib/lua/5.1/nvim-treesitter.so'
        no file '/nix/store/8p012cx5h66v6s3664fav3cgkn3mqnp5-luajit-2.1.1741730670/lib/lua/5.1/nvim-treesitter.so'
        no file '/usr/local/lib/lua/5.1/loadall.so'
stack traceback:
        [C]: in function 'require'
        /home/elias/.config/nvim/init.lua:227: in main chunk
 ```

Is this related? I've read something about migrations, but I'm not sure what I would need to change. My config for treesitter is just:

```nix
      {
        plugin = nvim-treesitter.withAllGrammars;
        type = "lua";
        config = ''
          require('nvim-treesitter.configs').setup { highlight = { enable = true } }
        '';
      }
```
