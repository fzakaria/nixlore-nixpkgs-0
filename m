From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] neovim-unwrapped: 0.12.5 -> 0.12.6
Date: Fri, 09 Oct 2026 22:32:41 +0000
Message-ID: <572220.c6090360227@nixpkgs.nixlore.dev>
In-Reply-To: <572220@nixpkgs.nixlore.dev>
References: <572220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572220#issuecomment-6090360227
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- `nvimpager` builds are flaky on `aarch64-linux`; hydra can reproduce the failure ([`aarch64-linux`](https://hydra.nixos.org/build/348104763), [`aarch64-darwin`](https://hydra.nixos.org/build/348101020); CC @lucc)
- avante-nvim fails because

```
Attempting to require module: avante.libs.jsonparser
Error in pre-vimrc command line..script /nix/store/7g20a9xcqibryp24wy8as321a1ac5sik-vimplugin-avante.nvim-0.2.3/plugin/avante.lua:
E5113: Lua chunk: ...RequireCheckHook/opt/testPlugin/lua/avante/utils/log.lua:73: avante.nvim: Invalid log level: 3
stack traceback:
        [C]: in function 'assert'
        ...RequireCheckHook/opt/testPlugin/lua/avante/utils/log.lua:73: in function 'set_level'
        ...RequireCheckHook/opt/testPlugin/lua/avante/utils/log.lua:109: in main chunk
        [C]: in function 'require'
        ...equireCheckHook/opt/testPlugin/lua/avante/utils/init.lua:9: in main chunk
        [C]: in function 'require'
        ...vimRequireCheckHook/opt/testPlugin/lua/avante/config.lua:192: in main chunk
        [C]: in function 'require'
        ...21a1ac5sik-vimplugin-avante.nvim-0.2.3/plugin/avante.lua:16: in main chunk
Entering Ex mode.  Type "visual" to go to Normal mode.
:Failed to require module: avante.libs.jsonparser
```

CC @teto @ttrei @aarnphm @jackcres
- Couldn't reproduce `windsurf.nvim` failure
