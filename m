From: "bmillwood" <bmillwood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/seerr: use lib.mkStateRevisionOption
Date: Sun, 19 Apr 2026 21:42:25 +0000
Message-ID: <509450.rc3107553226@nixpkgs.nixlore.dev>
In-Reply-To: <509450.r4136583877@nixpkgs.nixlore.dev>
References: <509450@nixpkgs.nixlore.dev> <509450.r4136583877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509450#discussion_r3107553226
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

when I first read your Discourse post about this proposal, I imagined not mapping anything to `int`, but instead using the same schema as `system.stateVersion`, and in particular having the `default` just be `system.stateVersion` itself.

One thing you might think is an advantage of mapping to ints is that you can change state version more often than every six months, for the benefit of our friends on `nixos-unstable`. But in fact `migrations` doesn't let you specify multiple migrations per underlying version. (You can work around this by inventing in-between versions, but you can do that without the ints, too.)

ints do more smoothly / explicitly model the fact that many `state.systemVersion` values will be equivalent on the module level, although one can also read this out of the migrations list / table.

keeping the identity mapping has the advantage (or potentially disadvantage, depending on your point of view?) that state versions embed knowledge of their date in them, which e.g. makes older versions look older.

It also means that in principle I can just immediately delete `stateVersion` from my config, see all the places that complain about being unable to set a default, and set their `stateVersion` variable to what mine used to be, without an intermediate step of "look up which package-local version that translates to".

It's also straightforward to know a version for this value that is definitely latest at the time of writing, whereas in the current proposal, the answer to that question is "the number of state migrations this package has ever had".

Anyway, no strong conclusion. I'd rather this got merged as-is without considering this comment at all than it got bogged down by thinking about this. But if you find my thoughts useful, there they are.
