From: "gitmpr" <gitmpr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] neovim-remote: fix nvr --version by replacing pkg_resources with importlib.metadata
Date: Thu, 25 Jun 2026 07:58:16 +0000
Message-ID: <535073.c4797087597@nixpkgs.nixlore.dev>
In-Reply-To: <535073@nixpkgs.nixlore.dev>
References: <535073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535073#issuecomment-4797087597
X-GitHub-Login: gitmpr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For context on why keeping `nvr` working is worth a local patch: the main reason to reach for `neovim-remote` is its `--remote-wait` behavior, which lets `nvr` act as a blocking `$GIT_EDITOR`. The invocation waits until the buffer is unloaded before returning, instead of terminating immediately (which otherwise aborts the commit with an empty message).

That said, this need is likely temporary. Neovim is adding `--remote-wait` natively (neovim/neovim#24788), with an implementation in flight at neovim/neovim#37951 that makes `nvim --remote` wait by default:

```lua
vim.env.GIT_EDITOR = "nvim -p --server $NVIM --remote"
```

A maintainer recently [confirmed](https://github.com/neovim/neovim/issues/24788#issuecomment-4793582131) they intend to revisit that PR. Once it lands, `nvr` is no longer needed as a separate tool for this use case. Until then, this fix keeps `nvr --version` and the package working.
