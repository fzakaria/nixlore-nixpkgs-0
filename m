From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-option: fails when flake.nix is not at the root of a local git repo
Date: Wed, 29 Oct 2025 03:48:21 +0000
Message-ID: <436214.c3459506061@nixpkgs.nixlore.dev>
In-Reply-To: <436214@nixpkgs.nixlore.dev>
References: <436214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/436214#issuecomment-3459506061
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> nixos-option -F "$PWD#default" || echo "❌ nixos-option FAILED with error 'attribute nixosConfigurations missing'"

You should be using something like `$PWD'?dir=foo/bar/baz'` as your flakeref, from the root of this repo clone. That goes for _all_ the commands.
And your subflake is trying to access some file outside of its own flake, that seems wildly wrong. Once it's copied to the store, it will end up looking like `/nix/store/<path>/../../resource.nix` which is effectively `/nix/resource.nix` (an invalid path).

But subflakes are pretty broken atm, and you are better off really following the standardised design to have the `flake.nix` at the root of the repo.
