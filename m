From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] bonfire: init at 1.0.7-beta.4
Date: Fri, 21 Aug 2026 03:00:58 +0000
Message-ID: <550073.c5364665501@nixpkgs.nixlore.dev>
In-Reply-To: <550073@nixpkgs.nixlore.dev>
References: <550073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550073#issuecomment-5364665501
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@adamcstephens, thanks for voicing your concerns, I hope I've addressed them all to your satisfaction below. Otherwise please let me know.

> I know you've put a bunch of work into this,

Unfortunately yes, that was a totally unexpected journey of 250h spanning 10 months,
paid however by the NGI/Nlnet at the same rate as GSoC,
so don't worry, I'm perfectly open to criticisms and even to keep it out-of-tree
because the usefulness over complexity ratio is too low.

> but if you're not a user of this complex stack then who is?

For extra context, AFAIK, the overwhelming majority of software
packaged by the Nix@NGI team are not used by anyone in the Nix@NGI team itself,
so my situation is not uncommon in the context
of that Nix@NGI team managing funds to package and maintain software
which have received NGI/Nlnet grants.

Though likely not as popular as mastodon, ejabberd, mobilizon, or even pleroma or akkoma,
Bonfire does have its own little community AFAICS
(at the moment, they are 147 accounts on `#bonfire-tech:matrix.org`
and 311 accounts on `#bonfire-networks:matrix.org`),
but at this point no one is using any version of this packaging
which has never been the subject of a large announcement on https://discourse.nixos.org
back when included in NGIpkgs (because I was reassigned to NGI Forge
before finishing an update https://github.com/ngi-nix/ngipkgs/pull/2155).

Bonfire's main developers have been helpful and responsive when I pinpointed any issue:
https://github.com/bonfire-networks/bonfire-app/issues?q=author%3Aju1m
But keep on using Docker so far.

> Why are they not the ones adding this package?

Maybe because it was that hard to package it.
AFAICS, 3 previous attempts at packaging or just servicing Bonfire with Nix
were done:

- @happysalada and @ivanminutillo,
wrote [an upstream's flake.nix](https://github.com/bonfire-networks/bonfire-app/blob/main/flake.nix)
using `mixFodDeps` and no dependency integrity (ie. `sha256 = null`).

- @Chickensoupwithrice [continued to work on it](https://github.com/ngi-nix/projects/issues/7#issuecomment-1907206385)
but was still unable to achieve reproducible builds.

- @fishinthecalculator, wrote [bonfire-nix](https://github.com/bonfire-networks/bonfire-nix)
and [bonfire-guix](https://github.com/fishinthecalculator/bonfire-guix)
but completely discarding the Nix packaging to use the Docker build of Bonfire.

> Who will maintain it moving forward if they have no vested interest in it being in nixpkgs?

Good chance is that it will remain the Nix@NGI team,
at least so long as NGI/Nlnet keeps on giving grants to Bonfire.
AFAIK, the latest NGI fund "Restack" allows to sponsor the Nix@NGI team to work on Bonfire
through this grant https://nlnet.nl/project/Sciety-ActivityPub/
part of the NGI0 Commons Fund program.

For the record, this latest update of Bonfire (`1.0.1-beta.11` -> `1.0.7-beta.4`)
required a month of work mainly because it:
- introduced `WITH_IA` (`xla`), `lumis`, and `mdex_native`;
- updated `opencv-4.11` to `opencv-4.13`;
- changed the way `justfile#_rel-compile-assets` works;
- broke [the UI test](https://github.com/bonfire-networks/bonfire-app/issues/2178);
- broke the PostgreSQL Unix connection (still unsolved, TCP is used instead for now);
- required to migrate from NGIpkgs to Nixpkgs.

Investigating why the packaging part broke is expectedly the hardest part,
often involving opening issues in Bonfire, or Elixir dependencies.
The service is a bit simpler, yet still has opened issues wrt. supporting Unix sockets.

> There are layers upon layers of workarounds here, and it seems incredibly fragile to me.

Yes, and there were even more workarounds in previous versions
(eg. `lazy_html` before [it was included in `deps_nix`](https://github.com/code-supply/deps_nix/pull/33#issuecomment-3536605131),
or backporting `opencv-4.11`),
hopefully each one has an explanation in inlined comments
to help future updates (be it my future self or someone else).

And yes, the humonguous size of Bonfire's closure
(spanning `mix`, `cargo`, `cmake`, `yarn` and `yarn-berry` packages)
makes it fragile.
Especially when there are incomplete lock files (eg. lumis),
or lock files not generated with the same activated options as this package (eg. `WITH_IA`).

Workarounds are documented so that when a similar problem happens somewhere else
there's already an example to follow to fix it.
But it's not workarounds I fear the most, it's `evision` (`opencv` bindings) and `exla` (`xla` bindings) packages,
because of their complexity; I hope to have reached a point where updating to the next (exact) revision they expect
will avoid troubles requiring to open issues against those dependencies, but there's always a risk:
I was able to manage the update to `opencv-4.13` this month with opening only
[1 upstream issue](https://github.com/cocoa-xu/evision/issues/326#issuecomment-5028775800)
that made the build less fragile (it's now giving `opencv`'s source-tree to `evision` instead of its installed-tree).
I don't know if those could be reused as is by other Elixir project depending on `evision` and `exla`,
but the path is beaten.

I guess updating the package more regularly (Bonfire has new release candidates almost every week)
would help to spot problems early on, which helps tracking them down, and not let them accumulate,
which is rapidly exhausting one's sanity.
Ideally Bonfire's devs would use Nix and care directly,
but it's not currently the case.

> When the next update breaks who will fix it?

My current contract with Nix@NGI runs up to December 2026.

> What about the one after that?

I can only speculate that it will remain me for the time being.

> I understand the other repo was archived, but that doesn't necessarily mean nixpkgs is the best place for it if there are no users.

For sure, I can't speak for the Nix@NGI team, but as far as I'm concerned,
I don't mind re-targeting that PR to Bonfire's upstream,
especially since you require a minimum user base upfront to accept this PR,
having it upstream instead/along Docker may foster even more such adoption of the Nix packaging.

> As an aside, you're in the github ngi team, but not in the team-list.nix file. At first I thought you were submitting this for other people to maintain.

I'm sorry for the confusion, though I work for them [I am not officially part of the Nix@NGI team](https://nixos.org/community/teams/ngi/)
and I don't even know if it would make sense for me to be notified as much as other team members are,
since besides Bonfire I'm not assigned to any other NGI-sponsored packages in Nixpkgs, like the others.

> The workarounds for deps_nix pulling in a completely different toolchain are frankly gross. I would prefer to see a fix submitted upstream to deps_nix to (optionally?) make the generated file acceptable in nixpkgs. This would be more valuable than hacking around the code we're committing here in nixpkgs. Have you pursued this?

I opened an issue 8 months ago:
https://github.com/code-supply/deps_nix/issues/42

It used to be a onliner `preConfigure = ""` before the evaluation bottleneck
[I tracked down above, 5 days ago](https://github.com/NixOS/nixpkgs/pull/550073#issuecomment-5305646099)
adding 22 lines to bypass `workarounds.rustlerPrecompiled` entirely.
I'll suggest to at least introduce a flag to disable Rust support in `deps_nix`.

> Do we really need to vendor all these Cargo.lock files?
> I understand the lumis situation and have worked with upstream to resolve that, but the latest release isn't quite right.

Good to know, and thanks for that.

> For the others though, can we not use cargoHashes instead?

I guess this could be achieved using the relevant `updateScript` yes.
I'll have to try, thanks.

> Back to maintainability, I think this is bordering on or already is unmaintainable.
> While there are downsides to using mixFodDeps,
> a large portion of this PR would disappear if that was used instead,

And so would reproducibility and whatever trust one can have in the resulting software
now plagued with binary blobs, possibly not even open source as it already happened.
As I argued in https://github.com/code-supply/deps_nix/issues/42,
I consider `mixFodDeps` to be no better than Docker.

> and would set future maintainers up for success.

Yet `mixFodDeps` has not set two previous attempts to full success.

But I do concede that caching at the package level (ie. `mixNixDeps`)
has much less importance in Elixir than in other languages like Nixpkgs' `haskellPackages`
because any change in `config/` will rebuild all Elixir deps,
and deps pinning is not shared by all `mixRelease`s in Nixpkgs
since there's no equivalent to the curated package set Stackage for Elixir.

> I fear this sets them up for failure and I am worried this will rot in nixpkgs accordingly.
> As someone who frequently builds all elixir/erlang packages,
> I'm concerned about what you've submitted here.

I understand, and you made your point very clear that this PR is too daunting
even for someone already at ease with Elixir packaging.
A warning I take very seriously.

Within the Nix@NGI team I pleaded in favor of properly packaging complex packages like Bonfire
for their [umbrella effect](https://en.wikipedia.org/wiki/Umbrella_species)
(eg. here on `beamPackages` (NGIpkgs' was ahead of Nixpkgs),
on `deps_nix` (adding workarounds)
and the Elixir dependencies directly).
But this could be achieved almost the same out-of-tree
albeit with a less thorough CI and with a greater temptation
to replace underlying helpers like `beamPackages` when they have shortcomings,
as I did in NGIpkgs.

I guess Bonfire's devs will agree to have this PR retargeted
to replace the 2yo [`flake.nix` upstream](https://github.com/bonfire-networks/bonfire-app/blob/main/flake.nix)
which has already bitrotten anyway, so it can hardly get worse.
But I'll forward your opinion and let the next Nix@NGI team meeting
decide what's the best way forward.

Thanks for your review,
Cheers.
