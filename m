From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.nvim-treesitter: add parser and query dependencies
Date: Fri, 16 Jan 2026 11:52:54 +0000
Message-ID: <480516.c3759695733@nixpkgs.nixlore.dev>
In-Reply-To: <480516@nixpkgs.nixlore.dev>
References: <480516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480516#issuecomment-3759695733
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using name `dependencies` instead of `requires` does not resolve the main problem, why duplicate the same logic for resolving dependencies for the wrapper and nvim-treesitter? Why wouldn't wrapper handle that?

Because of the symlinkJoin, which is done in _the wrong place_. After https://github.com/NixOS/nixpkgs/pull/479049, we can literally do zero changes to overrides.nix
