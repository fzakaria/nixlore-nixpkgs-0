From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obsidianPlugins & obsidianThemes: init
Date: Thu, 16 Jul 2026 14:28:45 +0000
Message-ID: <512118.c4993063529@nixpkgs.nixlore.dev>
In-Reply-To: <512118@nixpkgs.nixlore.dev>
References: <512118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512118#issuecomment-4993063529
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> i think it'd be better to first have a working version in a separate flake or the nur. if it works fine and there is enough interest, we can still integrate it into nixpkgs at a later date
> 
> would love to have some other maintainer opinions though

I was just about to start packaging the Obsidian plugins I use, for several reasons:

- Home Manager already supports providing plugin packages, both [as defaults](https://nix-community.github.io/home-manager/options/home-manager/programs/obsidian.html#opt-programs.obsidian.defaultSettings.communityPlugins._.pkg) and [per vault](https://nix-community.github.io/home-manager/options/home-manager/programs/obsidian.html#opt-programs.obsidian.vaults._name_.settings.communityPlugins._.pkg).
- This will ensure that updates arrive at my machines a little after release, giving the community a chance to detect any supply chain issues. Remembering to manually update plugins on each machine separately would be an error-prone chore by comparison.
- Since all my machines are deployed using deploy-rs, the odds of ever having incompatible plugin versions on different machines becomes near zero.
- Downgrades become much easier to do and manage.
- Any vulnerability scanning done in nixpkgs would lessen the burden on end users.

As for why nixpkgs, it's by far the easiest solution for any end users. Even figuring out that there's a repo for this sort of thing is a chore compared to [searching nixpkgs](https://search.nixos.org/packages?channel=unstable&query=obsidian). And if some plugins end up not being maintained in nixpkgs I expect that would be dealt with in a timely manner, as opposed to trusting a third party repo with no such processes in place.
