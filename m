From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] luaPackages.kulala-nvim: 6.29.0-1 -> 6.31.1-1
Date: Fri, 02 Oct 2026 13:52:13 +0000
Message-ID: <569283.c5953889916@nixpkgs.nixlore.dev>
In-Reply-To: <569283@nixpkgs.nixlore.dev>
References: <569283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569283#issuecomment-5953889916
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I looked into this a bit more. The plugin, formatter, and tree-sitter grammar are public again under `dont-be-evil-company`, but core is still private. The maintainer’s [updated comment](https://www.reddit.com/r/neovim/comments/1wse29v/comment/pcvdyip/) says core is no longer MIT, and newer plugin releases use token-gated downloads. Development is continuing: [6.33.1](https://github.com/dont-be-evil-company/kulala.nvim/releases/tag/v6.33.1) is already out.

Our core 0.37.0 source URL returns 404, but `cache.nixos.org` still has the exact source, dependencies, and built package. I checked that the cached source retains its MIT license and matches our source hash.

There is a separate concern with this update: [6.31.1 expects core 1.1.0](https://github.com/dont-be-evil-company/kulala.nvim/blob/v6.31.1/lua/kulala/globals/versions/backend.lua), while Nixpkgs supplies 0.37.0. The plugin skips its version check when an explicit core path is configured, as our override does.

I tested the combination on x86_64-linux. Basic HTTP requests worked through the 6.31.1 Neovim bridge, but the new keep-alive streaming path produced no incremental events and returned the whole response only after the connection closed.
