From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/matrix-appservice-discord: `nodeAppDir` missing error after update to 26.05
Date: Thu, 04 Jun 2026 00:54:01 +0000
Message-ID: <527654.c4617990960@nixpkgs.nixlore.dev>
In-Reply-To: <527654@nixpkgs.nixlore.dev>
References: <527654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/527654#issuecomment-4617990960
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Quoting Ross Brunton (2026-06-03 18:32 CEST):
> error: attribute 'nodeAppDir' missing
> 147| WorkingDirectory =
> "${cfg.package}/${cfg.package.passthru.nodeAppDir}";
> | ^

> The error pointing to this line here:
> https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/matrix/appservice-discord.nix#L147
>
> Having a look through the history of the package, it looks like this
> could have been caused by https://github.com/NixOS/nixpkgs/pull/493048
> given that the package structure has changed, but I don't know enough
> about the NodeJS internals to debug further.

Looks like the `passthru.nodeAppDir` attribute got completely omitted
during the rewrite of that package in the PR you mentioned.

I'm not sure whether the output file structure has changed at all.
Could you build the `matrix-appservice-discord` package and attach the
full tree of its file structure here?
