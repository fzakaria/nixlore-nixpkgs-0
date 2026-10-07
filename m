From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] osm2pgsql,tilemaker: use lua5_5
Date: Wed, 07 Oct 2026 18:42:45 +0000
Message-ID: <571454.c6044478150@nixpkgs.nixlore.dev>
In-Reply-To: <571454@nixpkgs.nixlore.dev>
References: <571454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571454#issuecomment-6044478150
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Wait, why don't we just keep the "lua" dependency? It will be updated when someone makes it point to a more recent lua, and we'll be happy right?

I'm going to be removing `lua` as a package that nixpkgs packages can depend on in #569839. It will just be an alias so that outside users can still run `nix-shell -p lua`.

> Now, we have an additional burden each time we upgrade these packages (do we need to bump lua as well? And we need not to forget).

The issue is that "forgetting to bump Lua" isn't possible to solve in general. Lua isn't backwards compatible, so many packages will need more time than others to add support for the next Lua version.

For the most part, keeping an unmaintained package on an unmaintained Lua version isn't an issue.
