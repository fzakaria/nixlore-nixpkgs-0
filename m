From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: add CUDA changes to 25.11 release notes
Date: Wed, 29 Oct 2025 00:50:57 +0000
Message-ID: <456510.c3459209460@nixpkgs.nixlore.dev>
In-Reply-To: <456510@nixpkgs.nixlore.dev>
References: <456510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456510#issuecomment-3459209460
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SomeoneSerge following up on https://github.com/NixOS/nixpkgs/pull/437723#issuecomment-3457634818: 

> One thing that came up on the weekly today is the new `meta.broken` behaviour: the PR makes the change to define all `cudaPackages.*` as "broken" unless `config.cudaSupport` is enabled globally. The motivation is understood to be to prevent the common mistake of mixing non- and CUDA-enabled dependencies, such as e.g. trying to use cpu-only torch in a CUDA-on torchvision build, or accidentally consuming cpu-only MPI for CUDA torch.

Yep! That's the goal -- unfortunately, the only way I could think of to achieve that currently is through the `meta.broken` mechanism. (Important to note: the change doesn't prevent people from using CPU-only builds of things -- it just makes it an error to use CUDA things without indicating CUDA should be enabled, under the assumption including CUDA things means they intend to use CUDA.)

> As a litmus test, we'd like the `torchWithCuda` expression in vanilla/non-CUDA nixpkgs instnaces to produce an early error, warning of the invalid combination. The present PR achieves this by refusing to evaluate `cudaPackages` in the first place. To be clear, this is a breaking change in the interface, which is fine per se. The drawback of this approach is we refuse to evaluate even the valid derivations, i.e. `cudaPackages.*` and their immediate (i.e. non-transitive, distance-1) reverse dependencies.

Ideally we'd have a mechanism which allows a derivation to be modified by its inputs -- like setup hooks, but restricted to evaluation. With such a mechanism we could say "`cuda_nvcc` itself doesn't require CUDA support, but including it in as a dependency means your derivation will".

But right now all I have is the sledgehammer of `meta.broken` -- so yes, `cuda_nvcc` being marked as broken when `config.cudaSupport` is not `true` is inaccurate but necessary to prevent things which consume it from carrying on without `config.cudaSupport` being set to `true`.

To me, this is very much a desirable trade-off: I've lost several weeks of my life at this point to helping people troubleshoot runtime failures and trace dependencies only to find out they've not configured support for CUDA correctly. I want it to fail fast and save me the effort -- it's a small bonus that using `meta.broken` in this way with `_cuda.lib.mkMetaBroken` means I can see failed assertions when evaluation is done with `--show-trace --trace-verbose`.

> I think the correct thing to do would be:
>
> - [ ] Introduce `options.cuda.allowMixing = mkEnableOption "..." // { default = true; }` (any more descriptive name)
> - [ ] Restore old `meta.broken` behaviour, conditioned on `config.cuda.allowMixing`
> - [ ] Change `release-cuda.nix` and `pkgsCuda` variant to set `allowMixing = false`
> - [ ] Lower the `config.cudaSupport` check into the leaves like `torchWithCuda`
>
> That said, the motivation for the change is quite relatable, and I'm still wondering if I'm being too conservative...

I'm wary of the top-level `config` options -- types and merging are well supported for Nixpkgs imports because `config` is processed by the module system, but when providing `config.nixpkgs.config` to a NixOS configuration we only get recursive attribute set updates (https://github.com/NixOS/nixpkgs/blob/095db24086fe02173d26755777bf1748c80fbc6c/nixos/modules/misc/nixpkgs.nix#L44), so it's last entry wins.

I'm open to discussing mixing in the future, but as Nixpkgs exists now it would create a great deal more pain for me to allow it and I *really* don't want to have to deal with that. I feel that, given the unfree licenses needed to build CUDA stuff, it's not too much to ask for users to ensure they also set `config.cudaSupport` (or even use `pkgsCuda`!).

EDIT: Clarified about `config.nixpkgs.config` as it pertains to NixOS system configurations.
