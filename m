From: "bmillwood" <bmillwood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/seerr: use lib.mkStateRevisionOption
Date: Mon, 20 Apr 2026 00:04:12 +0000
Message-ID: <509450.rc3107726877@nixpkgs.nixlore.dev>
In-Reply-To: <509450.rc3107553226@nixpkgs.nixlore.dev>
References: <509450@nixpkgs.nixlore.dev> <509450.rc3107553226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509450#discussion_r3107726877
X-GitHub-Login: bmillwood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/options.nix b/lib/options.nix
> @@ -375,6 +376,94 @@ rec {
> [...]
> +    simplest thing to do is to have NixOS systems with a `system.stateVersion`
> +    older than 26.05 use the old location for the data, and have newer systems
> +    use the new location.
> +
> +    This function defines an int-valued option that increments for each such
> +    change. In the above example, on systems where `system.stateVersion` is
> +    older than 26.05, the default value of this option will be 0. On newer
> +    systems, the default value will be 1.

> One of the major goals here is to be able to tell by manual inspection of system.moduleStateVersions which modules require migration. In the current implementation you determine that by whether the integer changes when you evaluate with different system.stateVersion settings. The identity mapping prevents that process.

In both the current implementation and the identity-map implementation, I think what I'd do is just look at `migrations` on each option and see if there's one above my current `system.stateVersion`, which seems faster and simpler than evaluating two different configs and diffing.

rhendric: good points. I guess I differ a little still:

1. I'm less against people getting the upgrade itch than you. After all, if the new state wasn't in at least some way better, why did we make the change at all?
2. I'm puzzled by the idea that wanting to know the latest module version is something to be discouraged: if I'm trying to run a config with no global `system.stateVersion`, I need to fill in all my module-specific versions, right? And when I'm adding a new module I claim it's not important for me to look at migration tables (yet), so helping me skip that step seems fine.
3. I agree specifying migrations is good and not automatable, but I would rather have module-local `stateVersion` and no migrations, than no module-local `stateVersion`. My hope is that not insisting on all migrations specified gets rid of `system.stateVersion` sooner, which seems worth it to me.

But the rest of your points stand and these are smaller objections than I had before :)
