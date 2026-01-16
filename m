From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.nvim-treesitter: add parser and query dependencies
Date: Fri, 16 Jan 2026 12:39:27 +0000
Message-ID: <480516.c3759852071@nixpkgs.nixlore.dev>
In-Reply-To: <480516@nixpkgs.nixlore.dev>
References: <480516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480516#issuecomment-3759852071
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't get your point, are you reading the diff? I am not duplicating anything, I am getting all parsers to get the `associatedQuery` from the dependencies and that is it, and since I already got the parser dependencies anyway, I am already including them directly. Furthermore, I am also not just changing the name from `requires` to `dependencies`, before I was adding dependencies derivations in the overrides, now instead of doing that, I made `parsers` and `queries` recursive, and am now adding the derivation directly in dependencies. Which is where the wrapper will get the necessary dependencies and add them as plugins, which you should now since you just made a PR modifying the wrapper. #479049 is unrelated to this PR

https://github.com/NixOS/nixpkgs/blob/845a72f02ad558f0e732ef1c6074df86e271dc1b/pkgs/applications/editors/vim/plugins/utils/vim-utils.nix#L144-L164
