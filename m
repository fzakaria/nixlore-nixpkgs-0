From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] neovim[-unwrapped]: 0.11.6 -> 0.12.0
Date: Sun, 29 Mar 2026 21:47:31 +0000
Message-ID: <504078.c4151154233@nixpkgs.nixlore.dev>
In-Reply-To: <504078@nixpkgs.nixlore.dev>
References: <504078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504078#issuecomment-4151154233
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### `sg-nvim`
```
       > vim.schedule callback: ...plugin-sg.nvim-1.1.0-unstable-2025-01-21/lua/sg/auth.lua:54: endpoint and token must be valid strings
       > stack traceback:
       > 	[C]: in function 'error'
       > 	...plugin-sg.nvim-1.1.0-unstable-2025-01-21/lua/sg/auth.lua:54: in function 'set'
       > 	...gin-sg.nvim-1.1.0-unstable-2025-01-21/lua/sg/request.lua:11: in function <...gin-sg.nvim-1.1.0-unstable-2025-01-21/lua/sg/request.lua:9>
       > 	...gin-sg.nvim-1.1.0-unstable-2025-01-21/lua/sg/request.lua:57: in function ''
       > 	vim/_core/editor.lua: in function <vim/_core/editor.lua:0>
       > :Failed to require module: sg.health
```
No idea what that is about :thinking:
The error doesn't look like it should be thrown when `require`ing a module: https://github.com/sourcegraph/sg.nvim/blob/775f22b75a9826eabf69b0094dd1d51d619fe552/lua/sg/auth.lua#L54 - especially not the `health` module.
