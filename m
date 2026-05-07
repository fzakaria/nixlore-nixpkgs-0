From: "daddykotex" <daddykotex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [25.11] direnv: build failure on darwin due to test-fish failure
Date: Thu, 07 May 2026 12:45:12 +0000
Message-ID: <507531.c4397206838@nixpkgs.nixlore.dev>
In-Reply-To: <507531@nixpkgs.nixlore.dev>
References: <507531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/507531#issuecomment-4397206838
X-GitHub-Login: daddykotex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Two staging-next merges bound the bug. [@puppe](https://github.com/puppe)'s bisect identified the first-bad commit; the channel pointer eventually advanced past the broken window.
> Channel rev 	Date (UTC) 	aarch64 `fish` outpath 	bytes
> `9b8e6819…` (last good per [@puppe](https://github.com/puppe)) 	2026-04-04 07:14 	`ch9xw4bf6…-fish-4.2.1` 	clean
> `8b0b82d9…` (first bad: staging-next-25.11 iter 5, [#502472](https://github.com/NixOS/nixpkgs/pull/502472)) 	2026-04-04 11:22 	`gngn7y9mn510m…-fish-4.2.1` 	poisoned
> `2da1cd39…` (channel stuck ~7 days) 	2026-04-28 → 2026-05-05 	`gngn7y9mn510m…-fish-4.2.1` 	poisoned
> `0c88e1f2…` (staging-next-25.11 iter 6, [#513189](https://github.com/NixOS/nixpkgs/pull/513189)) 	2026-05-05 17:43 	`s87z9chym2j5…-fish-4.2.1` 	clean
> `e3f3598f…` (current channel pointer) 	2026-05-06 01:25 	`s87z9chym2j5…-fish-4.2.1` 	clean
> 
> Each staging-next merge changes enough transitive stdenv inputs to flip `aarch64-darwin.fish.drvPath`. Hydra rebuilds fish at the new drv on whichever builder picks up the job. iter 5's rebuild hit the `RewritingSink` trigger: the sibling `fish.doc` output was in the worker's store at build start, `scratchPath != finalPath` for the `out` output, and `RewritingSink` in `registerOutputs` rewrote the literal `$doc` store-path references in `bin/fish`'s `__TEXT` segment — invalidating page hashes in `LC_CODE_SIGNATURE.CodeDirectory`. iter 6's rebuild didn't hit that condition; the resulting `bin/fish` is bit-clean. Both NARs now sit in `cache.nixos.org` permanently: poisoned `gngn7y9mn510m…` and clean `s87z9chym2j5…`, same source, opposite outcomes, determined by the building worker's store state at the moment of build.
> 
> [@Yanislavcore](https://github.com/Yanislavcore) — a flake whose `nixpkgs` (or `nixpkgs-darwin`) input resolves to `e3f3598f6dcc` (or any commit ≥ `0c88e1f2bdb9`) substitutes the clean `s87z9chym2j5…` from cache.nixos.org, no rebuild. If a build is still failing there, the lock probably hasn't actually advanced. `nh darwin switch -u` advances it; without `-u` the lock sits put. `nix flake metadata` shows what's locked. And drop any `direnv` overlay or fish-rev pin still in the flake — those force a different drv hash that resolves back to the poisoned bytes.
> 
> The structural fix is [NixOS/nix#15638](https://github.com/NixOS/nix/pull/15638). iter 6 didn't fix anything; that rebuild simply didn't trip the trigger. The next staging-next merge that re-flips `fish.drvPath` will rebuild fish on a fresh worker, and the outcome there depends on the same `scratchPath != finalPath` condition that differed between iter 5 and iter 6.
> 
> Tracked daily across three lanes at https://github.com/ak2k/nix-507531-scope (`nixpkgs-25.11-darwin` channel, synthesized `release-25.11` lane, `nixpkgs-unstable`).

Holy, that's impressive. And what you've done with https://github.com/ak2k/nix-507531-scope is bonkers. Kudos to you, thank you very much!
