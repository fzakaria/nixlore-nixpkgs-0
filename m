From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lixPackageSets.lix_2_9{1,2}: drop
Date: Fri, 05 Sep 2025 17:31:46 +0000
Message-ID: <426260.c3259225131@nixpkgs.nixlore.dev>
In-Reply-To: <426260@nixpkgs.nixlore.dev>
References: <426260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426260#issuecomment-3259225131
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wolfgangwalther So, I’m not convinced that keeping the previous default in the package set for the next release is that meaningful.

In particular, what we really care about for version upgrades is *bug‐compatibility* with the entire closure used in that version. For instance, the Lix and Nix decision was that the behaviour relied upon by our `lib` tests before https://github.com/NixOS/nixpkgs/pull/433710 was a bug and essentially undefined behaviour, and we’ll soon bump the toml11 version to one that breaks it. But there was no test for this behaviour previously, so if not for the test for the experimental TOML timestamps feature (which broke from the toml11 version update for unrelated reasons), you could silently get different evaluation behaviour depending on what version of toml11 you linked against – and indeed, I believe Nix has maintained support for the previous toml11 version, so the evaluation behaviour will in fact depend on this in practice, such that the same Nix version could fail to evaluate an expression with one dependency closure but not another. If that kind of thing was more load‐bearing for Nixpkgs evaluation… well, that would be unfortunate because it raises bigger questions around evaluation compatibility, but my point is that pinning an individual version doesn’t guarantee the properties you want by itself, when all of its dependencies are changing – and in particular you might not notice when you start depending on something like this. See also: changes in `std::regex` implementations and so on.

Additionally, I don’t think the Nix team’s version support policy really enables the kind of verification you want, either; a strict reading is that the default version from the previous stable Nixpkgs goes EOL as soon as the next stable Nixpkgs is released, so by our own guidelines we should be dropping the previous default ahead of the enxt Nixpkgs release, as it won’t be supported throughout its lifetime.

So, if you want to truly verify upgrade compatibility properties in CI, I don’t think there’s any way out of simply pinning the Nixpkgs release that you want to verify against, and pulling Nix implementations out of that. The alternative is to maintain that property reactively rather than proactively, fixing it when issues are reported, which I personally feel is fine.

Therefore, it’s my opinion that it doesn’t really matter what versions we have in `master`, and the Lix team can be free to drop basically whatever they want (although of course it would be very inconvenient to drop security support for the default version on the current Nixpkgs stable release, still). I also think that backporting a bump of the default is risky, not because it’ll definitely include known breaking changes, but simply because it inevitably means exposing users on stable to significant internal changes that are somewhat likely to cause regressions at least some of the time, or bug fixes that break their spacebar‐heating workflow. I’m not saying we should never do it, but in the absence of major bugs or a lack of security support I think it’s best to avoid getting into the habit.
