From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vim-full: use Lua 5.5
Date: Mon, 05 Oct 2026 15:28:21 +0000
Message-ID: <570530.c5997607765@nixpkgs.nixlore.dev>
In-Reply-To: <570530@nixpkgs.nixlore.dev>
References: <570530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570530#issuecomment-5997607765
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think Lua 5.5 makes sense here. `vim-full` previously used regular Lua 5.2, not LuaJIT, and the pinned Vim source has [explicit Lua 5.5 support](https://github.com/vim/vim/blob/v9.2.1001/src/if_lua.c#L218). The Lua interface tests also passed with 5.5.

Neovim is different: it targets Lua 5.1 semantics and recommends LuaJIT. Vim supports either implementation, and this change preserves the `lua` override for anyone who wants LuaJIT.

(That said, I don't maintain vim, just neovim/lua ecosystem and could go whichever way vim maintainers feel)
