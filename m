From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] rusty-v8: generalize and adopt it for all packages requiring rusty-v8 where feasible
Date: Wed, 01 Jul 2026 22:05:38 +0000
Message-ID: <533935.c4860403471@nixpkgs.nixlore.dev>
In-Reply-To: <533935@nixpkgs.nixlore.dev>
References: <533935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533935#issuecomment-4860403471
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Since rusty-v8 builds aren't cheap I think I've mentioned before but I'm not a fan of this unless we track how many separate versions we're building & have a policy around how many versions back people can go.
> 
> I had a look around hydra to see if I could get the build times for rusty-v8 under deno but since it's not a top level package I couldn't manage to pull that info.

@06kellyjac

### Version overview
Currently (this PR and master):
- 145.0.0: spacetimedb, goose-cli
- 146.4.0: codex, codex-acp
- 146.9.0: brioche
- 149.3.0: deno

When updating all the packages:
- 145.0.0: spacetimedb, goose-cli
- 146.4.0: codex
- 147.4.0: codex-acp
- 149.0.0: brioche
- 149.4.0: deno

### Build times
The latest hydra build of rusty-v8 149.3.0 took (build phase, but that's most of the total time):
- x86_64-linux: [10 minutes](https://hydra.nixos.org/build/334068304/nixlog/1)
- aarch64-linux: [65 minutes](https://hydra.nixos.org/build/334068305/nixlog/1)
- aarch64-darwin: [40 minutes](https://hydra.nixos.org/build/334070166/nixlog/1)

### Package version modalities
We have exactly nine packages in nixpkgs that need rusty-v8. The packages vl-convert-python, windmill, router have ancient rusty-v8 versions, and I didn't touch them.
All the others require _relatively_ recent rusty-v8 versions.

If we want to keep the six relevant packages in nixpkgs and want to build rusty-v8 for them from source, it will take some more effort. I would not dare to use a different major rusty-v8 version, and when I did inconsistent builds, I think I got linking eroors in such situations. This leaves us with upgrading the minor version, which I can try. In both above version lists, we can save one rusty-v8 build through it.
I'd restructure the plumbing in nixpkgs to offer one package for each required major version to consume by depndents, similar to e.g. electron_40, electron_41, electron_42 et al. I'm not sure how automatic package updates can work, but I'll look into it.

The only other way to further reduce the amount of rusty-v8 versions to build is to not build some of these versions from source at all. I want to avoid this since we have the infrastructure for it.

### Policy on old rusty-v8 versions
For now, the delta between versions (145 to 149) is rather small and it's easy to support them at the same time. When they somehow diverge too much, we could:
- Switch to binary downloads: this drives this PR partially ad absurdum
- Remove those packages: unpopular, not generally doable
- Split out/"vendor" the build recipe for such packages: this keeps the "main" rusty-v8 build script maintainable while profiting long-term from source-built versions. It does increase duplication a bit, but that is warranted depending on package, I'd say.

### Minifying dependencies
To avoid some rebuilds, I can remove some dependencies from rusty-v8, in particular in the rust toolchain part. There are some that are not strictly required, but I added them to resemble the upstream available tools in their toolchain.
I guess I bring this forward in another PR? Edit: See https://github.com/NixOS/nixpkgs/pull/538090.

### Hydra/Infrastructure impact
Asking the responsible people themselves: @NixOS/infra how do you see building not one rusty-v8 version, but 3-6 ones? As there are currently six relevant packages in nixpkgs, there is a maximum of six rusty-v8 versions to build (for now). I will look into keeping it at 3-4 (see above).
Anything to think about to keep the infrastructure impact small?

---

> You'll need to amend your commits to have the tool name please

Fixed, thanks. I clearly didn't read the requirements carefully enough.
