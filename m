From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_rocmPackages_7.2.3_=E2=86=92_10.1?=
Date: Sat, 24 Oct 2026 01:15:47 +0000
Message-ID: <563157.c6378036505@nixpkgs.nixlore.dev>
In-Reply-To: <563157@nixpkgs.nixlore.dev>
References: <563157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/563157#issuecomment-6378036505
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

10.1 pulls in a `llvm` 24 dependency where neither [upstream](https://github.com/llvm/llvm-project/releases) nor `nixpkgs` has a proper release at the moment. 10 only requires `llvm` 23. Going through 10 first means most of the needed package updates can be cleared first without needing to mix in a ~git `llvm` dependency too as prerequisite.  (based off https://github.com/NixOS/nixpkgs/compare/master...anund:nixpkgs:rocm10-scout, not the open 7.2.3 -> 10.1 pr)

Few things that can help:
- help in testing PR's as the change set is merged piece wise into nixpkgs
- build the change set with your own use case (maybe setting `clr.localGpuTargets` to save some build time)
- identify if you need gpu arches not listed in `clr.gpuTargets` on the `_10` package set and any work that might be needed to support them
- list other projects/packages that aren't in the above `nixpkgs-review` that eventually need fixing once `rocmPackages_10` is a build-able thing in nixpkgs
- work through the ~4-6 hardcoded lists of "gfx-" targets in various packages and figure out a more ~central way to keep those lists updated (rather than per package)
- figure out a packaging strategy for `mvisionx` in `nixpkgs` while it's not fully integrated into `therock` upstream https://github.com/ROCm/MIVisionX/issues/1767 (is it just using their latest release as done in the changeset good enough?)
- figure out why `rocmPackages_10.miopen.passthru.tests` fails to open some models in the changeset
- figure out why the `clr` impure tests `opencl-cts` and `spirv` fail on master
- ~~figure out a backport strategy for `openmp` plugin woes in `rocprofiler-sdk`~~ https://github.com/ROCm/rocm-systems/pull/7789 (see below, some validation required)
- if you have access to bigger machines build `nom-build ~/src/nixpkgs --no-out-link -A pkgs.pkgsRocm.rocmPackages_10.rocm-tests.passthru.tests.rocmPackagesDerivations` to see if something oom's with the changes to the list of supported gpu's and `composablekernels`

Pick any that takes your interest.
