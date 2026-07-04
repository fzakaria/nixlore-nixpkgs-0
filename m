From: "connor-grady" <connor-grady@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/authelia: All secrets are globally readable in nix store
Date: Sat, 04 Jul 2026 23:31:25 +0000
Message-ID: <538350.c4884138892@nixpkgs.nixlore.dev>
In-Reply-To: <538350@nixpkgs.nixlore.dev>
References: <538350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/538350#issuecomment-4884138892
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Agreed with @nicomem and @xokdvium.

To be more explicit (and forewarning that this is just my personal interpretation), path literals in Nix can behave somewhat strangely on first encounter due to purity constraints. Reaching outside the Nix store is an impurity, so path literals are checked at eval time, and implicit coercion to strings is done by extracting their contents. That allows for everything after coercion to be properly sand-boxed.

NixOS/Nixpkgs get around this by frequently using `lib.types.path` for the internal type system (and many, many modules use this, not just authelia). The type can be translated into normal Nix as basically "a path literal OR a string that looks like a path". When a `lib.types.path` object is actually a path literal, it is usually handled in the above way. But when it is a "string that looks like a path", the string is usually handled directly, getting around purity constraints by delegating path resolution to runtime.

The pattern described above is explicitly and purposefully supported by the NixOS systemd module (`nixos/lib/systemd-lib.nix`):
```nix
s = optionalString (env.${n} != null) "Environment=${toJSON "${n}=${env.${n}}"}\n";
```
The interpolation in `env.${n}` uses bare Nix for resolution, so path literals like `/foo/bar` are handled like I described. On the other hand, "strings that look like paths" like `"/foo/bar"` are handled the way you want, being directly injected.

Just for the record, if you ever want an escape hatch from NixOS helpers misbehaving (which this is not actually an example of), you can always directly modify the systemd service config yourself via something like
```nix
systemd.services.<service>.serviceConfig.Environment = [ "SECRET_FILE=/foo/bar" ];
```
> Though of course there needs to be a better type in the module system to guard against such mishaps.

There already is: `lib.types.externalPath`. It rejects Nix path literals and only admits "strings that look like a path". As a bonus, it also performs checks at eval time to make sure that the path doesn't point into the nix store as well. We (and a huge number of other modules as well) should probably use that type instead of the more permissive `lib.types.path` to avoid this sort of confusion. I'm happy to submit a PR constraining the type in at least the authelia module.
