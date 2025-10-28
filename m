From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/99] cudaPackages: build redists from manifests and add CUDA 13
Date: Tue, 28 Oct 2025 17:25:18 +0000
Message-ID: <437723.c3457634818@nixpkgs.nixlore.dev>
In-Reply-To: <437723@nixpkgs.nixlore.dev>
References: <437723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437723#issuecomment-3457634818
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Started reviewing when I woke up yesterday, but the PR got merged in the process.
I'll still try to catch up during the week.

#### `meta.broken`

One thing that came up on the weekly today is the new `meta.broken` behaviour: the PR makes the change to define all `cudaPackages.*` as "broken" unless `config.cudaSupport` is enabled globally. The motivation is understood to be to prevent the common mistake of mixing non- and CUDA-enabled dependencies, such as e.g. trying to use cpu-only torch in a CUDA-on torchvision build, or accidentally consuming cpu-only MPI for CUDA torch. As a litmus test, we'd like the `torchWithCuda` expression in vanilla/non-CUDA nixpkgs instnaces to produce an early error, warning of the invalid combination. The present PR achieves this by refusing to evaluate `cudaPackages` in the first place. To be clear, this is a breaking change in the interface, which is fine per se. The drawback of this approach is we refuse to evaluate even the valid derivations, i.e. `cudaPackages.*` and their immediate (i.e. non-transitive, distance-1) reverse dependencies.

I think the correct thing to do would be:

- [ ] Introduce `options.cuda.allowMixing = mkEnableOption "..." // { default = true; }` (any more descriptive name)
- [ ] Restore old `meta.broken` behaviour, conditioned on `config.cuda.allowMixing`
- [ ] Change `release-cuda.nix` and `pkgsCuda` variant to set `allowMixing = false`
- [ ] Lower the `config.cudaSupport` check into the leaves like `torchWithCuda`

That said, the motivation for the change is quite relatable, and I'm still wondering if I'm being too conservative...
