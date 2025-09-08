From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tests.cc-wrapper.supported: update list of aliases
Date: Mon, 08 Sep 2025 20:24:14 +0000
Message-ID: <441108.c3267848433@nixpkgs.nixlore.dev>
In-Reply-To: <441108@nixpkgs.nixlore.dev>
References: <441108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441108#issuecomment-3267848433
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How about I try to fit the rough outline into the margin and if you think it’s reasonable that’ll incentivize me to put it up in a proper issue :)

Problems with the current system:

1. We mix “permanent aliases for convenience” and “aliases with an expiry date” in a fairly unprincipled manner.
2. Users of non‐throwing expiring aliases do not get warnings about them, so they have no way to know they’re meant to migrate until they become hard errors.
3. We write ad‐hoc messages for all of our throws even though 90% of them are down to like three or four causes.
4. The script to delete old aliases works line‐by‐line and can break evaluation. It also goes by date, rather than release, even though commits don’t know when they’ll get merged and it really makes no sense to have a cut‐off that isn’t based on the release an alias was added.

So:

1. Let’s separate out convenience aliases and expiring ones, and represent the latter as structured data, including the release the alias was added, and either the renamed package it points to, or a reason for removal (with stock options like `insecure`, `unmaintained`, and so on, to cover the vast majority of cases).
2. Renames get transformed into `lib.warnOnInstantiate "foo has been renamed to bar, please update" bar`; removals get transformed into throws.
3. The removal script operates on the structured data and applies the process of “turn warnings into throws after one release”, “drop throws a release after they are added or become throws”.

This is as far as I got thinking about this previously. We could then expose the alias data as `pkgs.aliases` or something and consume it here. But insofar as this still involves `config.allowAliases` conditionals and doesn’t handle aliases in package sets, it’s certainly still not ideal.

So how about, taking it a bit further: we have a `mkAlias` function to handle the structured data → alias conversion; if it’s a rename and `config.allowAliases`, it behaves as described above; otherwise, it produces a `throw`. This is a slight downgrade in “alias protection” from the current `config.allowAliases`: stuff can still take the alias as an input as long as it never forces its evaluation, which would then break when the alias is later removed. Not sure how big a deal that is – other than making the removal process less automated, I can imagine it breaking a `passthru.*` thing that CI doesn’t evaluate, for instance.

The temptation is to have `callPackage` detect when it’s passing along an alias when `!config.allowAliases` and break it. That would require `callPackage` to become stricter in the values it passes along… which should be fine for derivations, although I’m not sure how expensive it is to do a simple `builtins.seq` like that, but could be dodgy for things like flag values. I don’t know if there’s a good way we could have `mkAlias` signal to `callPackage` when it’s going to be passing along an alias other than through its return value, because you can have aliases that aren’t in proper scopes or anything. Perhaps we could do the alias‐filtering at scope creation time to encourage the use of explicit scopes – `mkAlias` always returns a structured value, putting it in a scope gets detected, rewrites the value as appropriate, and leaves a record of the structure ddata in `__aliases`? And then this could look at `lib.removeAttrs llvmPackageSets (lib.attrNames llvmPackageSets.__aliases)`, or such.
