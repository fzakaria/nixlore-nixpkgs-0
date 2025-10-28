From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Tracking] Nixpkgs GitHub teams should match `lib.teams`
Date: Tue, 28 Oct 2025 17:25:49 +0000
Message-ID: <456365.c3457636933@nixpkgs.nixlore.dev>
In-Reply-To: <456365@nixpkgs.nixlore.dev>
References: <456365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/456365#issuecomment-3457636933
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Note that darwin-core intentionally sounds like not just general Darwin stuff, renaming it darwin seems like a step backwards to me.

Hmm, that naming was always just to disambiguate the GitHub team from `@NixOS/darwin-maintainers` in my eyes, since it’s `lib.teams.darwin` and I’ve at least always referred to it as the “Darwin team”, in line with the “CUDA team”, “Haskell team”, etc. – I remember us bikeshedding a lot on how to name the GitHub teams, though :) 

I think `@NixOS/darwin-help` might have been the best candidate I came up with previously, so that or `@NixOS/darwin-support` seem good to me. Those may get people pinged for user issues on Darwin, rather than issues with contributions, but that might be fine?

I agree that renaming isn’t the central question here though, though it does seem confusing that `lib.teams.darwin`’s description starts with “Maintain …” but is not `@NixOS/darwin-maintainers`. (“`@NixOS/darwin-maintainers` is Nixpkgs maintainers who are interested in contributing to Darwin support” doesn’t quite work either, since not everyone in the team is a Nixpkgs maintainer.)

I think the bigger question we have to tackle, though, is – do we want it to be a codified special case, or how do we structure the GitHub side of things so that the team “naturally” doesn’t cause issues if we want to enforce that Nixpkgs GitHub teams have entries under `lib.teams`? I suppose the team triage permission for Nixpkgs could be dropped, since anyone who is in the maintainer list will inherit it anyway.

A few more thoughts:

Generally we expect `lib.maintainers` entries to be attached to at least one package, either directly, or indirectly through a team. Correspondingly, I think it probably only makes sense to have a `lib.teams` entry if we expect them to be listed as maintainer/codeowner of at least one package or file? In that regard:

* Is `@NixOS/channel-updaters` even still relevant? Certainly like the merge bot it’s just a technical thing and shouldn’t be in `lib.teams`.

* `@NixOS/nixos-release-managers` probably wouldn’t maintain any packages, but could plausibly be codeowners of a file like `lib/.version`. It seems like a rename to `@NixOS/release-managers` would be in order, as they handle Nixpkgs releases too.

* We can probably find something for `@NixOS/nixpkgs-core` to be codeowner of, if we think a `lib.teams` entry would be useful.

I guess the question is whether we have reason to want `lib.teams` entries that would never be referenced from Nix code.
