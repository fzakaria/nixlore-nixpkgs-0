From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.sidekick-nvim: remove optional runtime dependency
Date: Sat, 25 Jul 2026 12:26:43 +0000
Message-ID: <545579.r4779249889@nixpkgs.nixlore.dev>
In-Reply-To: <545579@nixpkgs.nixlore.dev>
References: <545579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545579#pullrequestreview-4779249889
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

issue: Because [`nes` is enabled by default](https://github.com/folke/sidekick.nvim/blob/208e1c5b8170c01fd1d07df0139322a76479b235/lua/sidekick/config.lua#L11), I would argue that copilot-language-server is not really an optional dependency.

To make it an optional dependency, the plugin should check if it's enabled (e.g. via `vim.lsp.config`) at runtime and enable the setting only if the LSP client is enabled.
I'd suggest to open a PR for that upstream. I don't know if it's feasible because the language server's binary name might not be the same on all platforms/distros.
If it gets rejected and you'd like to remove `copilot-language-server` from the dependencies, then we should add a config for this plugin to disable `nes` if the LSP client isn't enabled here.
