From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/seerr: use lib.mkStateRevisionOption
Date: Sun, 19 Apr 2026 23:04:13 +0000
Message-ID: <509450.rc3107649671@nixpkgs.nixlore.dev>
In-Reply-To: <509450.rc3107553226@nixpkgs.nixlore.dev>
References: <509450@nixpkgs.nixlore.dev> <509450.rc3107553226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509450#discussion_r3107649671
X-GitHub-Login: rhendric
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

> using the same schema as `system.stateVersion`, and in particular having the `default` just be `system.stateVersion` itself.

In favor of that suggestion, I notice that `services.stalwart` recently [sprouted its own `stateVersion`](https://github.com/NixOS/nixpkgs/pull/489143) using that convention instead of this one. Their implementation doesn't even use `system.stateVersion` as a default.

Against that suggestion (point by point):

> keeping the identity mapping has the advantage (or potentially disadvantage, depending on your point of view?) that state versions embed knowledge of their date in them, which e.g. makes older versions look older.

Yeah, I do see that as a disadvantage. I don't want users to get the itch to raise this number to avoid being ‘outdated’. Guarding genuinely deprecated features or behavior shouldn't be a job for `system.stateVersion` or this refinement, IMO; such things should get dedicated options with an explicit deprecation cycle: introduce the option, warn if the option is false, remove the option. The `stateVersion` pattern should be reserved for things that can safely remain the way they are indefinitely. (Maybe I should add that to the manual section?)

> It also means that in principle I can just immediately delete `stateVersion` from my config, see all the places that complain about being unable to set a default, and set their `stateVersion` variable to what mine used to be, without an intermediate step of "look up which package-local version that translates to".

For such use cases I'm picturing using `system.moduleStateVersions` instead. With some minor formatting, it's basically a Nix module that can be pasted or imported into a config to get all the `stateVersion`s used by your current config (and adding filtering so that it's all the `stateVersion`s that haven't been set explicitly by the user would also be approximately a one-liner). I'm not advertising this in the documentation yet, but if this pattern subsumes all the `system.stateVersion` uses, I expect it'll go there, or in a user-friendly migration tool.

> It's also straightforward to know a version for this value that is definitely latest at the time of writing, whereas in the current proposal, the answer to that question is "the number of state migrations this package has ever had".

As in the ‘makes older version look older’ case, this is a pattern of thought I want to discourage.

> another advantage of using the identity mapping is that translating modules that currently use `system.stateVersion` goes from being mostly mechanical to almost completely mechanical, which I think could be a big help in spreading adoption quickly

I want module authors to describe the migration steps users need to take; I don't think there's any mechanical way to fill that in usefully, barring things like coding agents. (And if we're going there, I don't think the current design poses any additional challenge with that.)

And on a third hand:

> One thing you might think is an advantage of mapping to ints is that you can change state version more often than every six months, for the benefit of our friends on `nixos-unstable`. But in fact `migrations` doesn't let you specify multiple migrations per underlying version. (You can work around this by inventing in-between versions, but you can do that without the ints, too.)

This is something I don't want to support if it complicates the design any tiny amount — not because I believe in making unstable users suffer, but because all I want is for this to be competitive with `system.stateVersion`, which is also one-per-release. The goal is to make that specific thing less cursed, not to be the final word on versioning and migrations. I have no objection to modules rolling their own way of versioning their state or their defaults, with any schema and any minimum frequency, as long as it doesn't take a dependency on `system.stateVersion` — in the long run, I know there are more things people want to try in this space, and they should be tried.
