From: "Yethal" <Yethal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nushell: mv plugins under by-name/, add nushell.withPlugins via makeBinaryWrapper, add nixos nushell module
Date: Mon, 20 Jul 2026 08:11:49 +0000
Message-ID: <543446.c5020093808@nixpkgs.nixlore.dev>
In-Reply-To: <543446@nixpkgs.nixlore.dev>
References: <543446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543446#issuecomment-5020093808
X-GitHub-Login: Yethal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@andrewzah I gave it some more thought yesterday and I think there are two completely different use cases here that I've conflated together. 
One use case is user's login shell and here the approach taken by the Home Manager module is the correct one. 
However, for devShells, nix-shell scripts etc it would actually be beneficial to have a package with exposed plugins so that people can use nushell with plugins automagically loaded in. 

I think the most correct solution that services all uses cases would be to implement both approaches, have `programs.nushell` module implementing plugin registration for login shells and have a wrapped package for devShells/nix-shell scripts.
