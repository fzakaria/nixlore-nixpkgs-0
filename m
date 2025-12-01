From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cachix: move to `by-name`, build without docs
Date: Mon, 01 Dec 2025 12:14:46 +0000
Message-ID: <466253.c3596220202@nixpkgs.nixlore.dev>
In-Reply-To: <466253@nixpkgs.nixlore.dev>
References: <466253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466253#issuecomment-3596220202
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Not sure I remember why we moved from justStaticExecutable in #279600
> 
> The advantage of _not_ using the `justStaticExecutables` _for the top-level package only_ is that we have fewer builds to do. With the change proposed in this PR, we have to build `cachix` twice, once for `haskellPackages.cachix` and once for the top-level.
> 
> I think it would be better to move `justStaticExecutables` into `configuration-nix.nix`, so that cachix will always be built with it - and then make top-level just refer to the already-built bin output.

I'm not sure that's going to work with things like hercules-ci-agent depending on the library of cachix.
