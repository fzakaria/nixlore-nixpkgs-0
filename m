From: "BirdeeHub" <BirdeeHub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.osenv: init at 1.1.2
Date: Thu, 21 May 2026 02:18:07 +0000
Message-ID: <522382.c4504196480@nixpkgs.nixlore.dev>
In-Reply-To: <522382@nixpkgs.nixlore.dev>
References: <522382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522382#issuecomment-4504196480
X-GitHub-Login: BirdeeHub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`setfenv` is for lua function environment.

This is for environment variables. This is like `vim.env`. It sets (and gets) process environment variables. Like `os.getenv`, but also able to set them. Because `os.setenv` does not exist. Normally to do this, one must use something like include `luaposix` or `luv` to get the ability to set them (or to enumerate them, meaning to figure out which are available). Setting them via `os.execute` or `io.popen` does not work because that happens in a sub-process, although one could implement printenv that way theoretically.

Polyfill means, "This adds something that is present in 1 version of the language that is not in this one". Which, neovim is not another version of lua, more like a runtime/stdlib but it still kinda fits.

It makes `vim.env` available outside of neovim, with some extra features (set if not already set, enumerate the whole process env like `printenv` does but for lua, clear/overwrite).

So, some may even want to replace their `vim.env` with this instead, (but we can leave that up to them to call `buildNeovimPlugin` themselves it doesn't need to be added to `vimPlugins`, although we could, it would work as-is after my recent change to `buildNeovimPlugin`)

Basically any lua script that runs something else via `io.popen` would find something like this useful. And it has a nice interface which people are used to using and already have in existing lua code.
