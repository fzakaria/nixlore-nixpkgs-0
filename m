From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Setting `meta.problems` cause eval CI to fail!
Date: Wed, 17 Jun 2026 13:32:46 +0000
Message-ID: <523712.c4730792308@nixpkgs.nixlore.dev>
In-Reply-To: <523712@nixpkgs.nixlore.dev>
References: <523712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/523712#issuecomment-4730792308
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately @caverav's fix in https://github.com/NixOS/nixpkgs/pull/523892 isn't the right one, because there's a reason CI checks that no warnings are thrown: To avoid Nixpkgs itself causing these warnings, and therefore users having to deal with warnings they didn't cause nor can fix. For meta.problems, we're in the precarious situation where we want these warnings/errors to be there for end-users, but still prevent their use in Nixpkgs.

The only comparable thing is [aliases.nix](https://github.com/NixOS/nixpkgs/blob/1fbad9f3afcdd4621b84120c22404ea4e310485d/pkgs/top-level/aliases.nix), which is an internal overlay that's only [conditionally enabled](https://github.com/NixOS/nixpkgs/blob/1fbad9f3afcdd4621b84120c22404ea4e310485d/pkgs/top-level/stage.nix#L163), while [disabled in CI](https://github.com/NixOS/nixpkgs/blob/1fbad9f3afcdd4621b84120c22404ea4e310485d/ci/eval/outpaths.nix#L31). However we can't do the same, because we need this to happen for arbitrary packages throughout Nixpkgs, we don't have all packages with meta.problems in a single overlay that could just be turned off.

The only solution I'm able to imagine at the moment is to introduce `config.attrPathsToRemove` ([PoC here](https://github.com/tweag/nixpkgs/commit/409f7d6372891a01ba1a68504583cecacbd43d66)), and doing two evals:
- The first eval to determine which packages have `meta.problems` (or maybe even more generally, which ones are failing evaluation, while making warnings fail too)
- Do another eval while passing in all problematic packages as `config.attrPathsToRemove`, this ensures that all problematic packages are not used throughout Nixpkgs

I should have some time to look into this, especially also because it's going to be essential for https://github.com/NixOS/nixpkgs/pull/531180, but the change probably needs to happen near https://github.com/NixOS/nixpkgs/blob/master/ci/eval/default.nix

Edit: Figured out a better way, no time to push the code until later today or tomorrow though :)
