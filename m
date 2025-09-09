From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] top-level/aliases: split into files by release
Date: Tue, 09 Sep 2025 20:29:35 +0000
Message-ID: <441492.c3272169845@nixpkgs.nixlore.dev>
In-Reply-To: <441492@nixpkgs.nixlore.dev>
References: <441492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441492#issuecomment-3272169845
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Merge conflicts are one thing, yes. But we should really try to put them into the general `by-name` folder, which would make some things easier. For example, we wouldn't need to check for conflicts between aliases and package definitions anymore etc. - we should really treat `by-name` as the authoritative source of naming down the road.

Sure, makes sense to me. Standard `by-name` caveat, though: you actually need to do `{ mkRenameAlias, ... }@args: (mkRenameAlias "25.11" "renamed-package").override args` for renames, which sucks.

Scattered thoughts:

* `lib.warnOnInstantiate` already returns an appropriate “dummy derivation” for rename aliases. We can just attach a `meta.isAlias` and ensure `callPackage` warns appropriately when it’s used.
* We still need to handle aliases to package sets, and those ought not go in `by-name`.
* Similarly, we can do a `lib.throwOnInstantiate` for throwing aliases. This isn’t going to catch `builtins.seq pkgs.some-throwing-alias 123`, though, even if we make `callPackage` smart about forwarding on the throw. I don’t know how much it matters to catch that before the hard removal.
* We’re limited in how much we can make warn or throw by whatever `nix search` looks at. Ideally `nix search` would not be bad, but oh well.
* If we can make warnings reliably happen, do we actually need `!config.allowAliases` given that we have `NIX_ABORT_ON_WARN=1`?
