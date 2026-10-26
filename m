From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/nix: Easy to make nix daemon unable to build with features
Date: Mon, 26 Oct 2026 03:29:45 +0000
Message-ID: <579022.c6407577773@nixpkgs.nixlore.dev>
In-Reply-To: <579022@nixpkgs.nixlore.dev>
References: <579022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/579022#issuecomment-6407577773
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How do we reasonably go about adding eval errors for documented compatibility problems? There would be drift between how Nix evals and what Nix expects. Say in the future `cgroups` becomes a default and thus doesn't need to be enabled for `auto-allocate-uids`. Who keeps up with that and who then removes it from evaluation? What about if someone wants to use an older version of Nix where that's not default. Do we add an assertion to check the version of the derivation before firing the assertion?

I think it's not reasonable to add this. Maybe if Nix had an automatic way to check configuration errors through some CLI, like `nix --check`, which could be ran during the `checkPhase` of the build. Otherwise, it would just be manual hackery.
