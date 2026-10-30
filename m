From: "mikatammi" <mikatammi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] kvmtool: 0-unstable-2026-08-06 -> 0-unstable-2026-11-27
Date: Fri, 30 Oct 2026 15:18:45 +0000
Message-ID: <581013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581013
X-GitHub-Login: mikatammi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

kvmtool has applied the four fixes that this package fetched or that this PR was going to fetch: the FDT alignment fix from #580284, and the three that this PR first added (the feature checks under stdenv's make, x86_64 cross builds, and lkvm on x86_64 with musl). So this PR now bumps kvmtool to its current master instead, and the strlcpy workaround and the FDT fetchpatch go.

Three fixes that kvmtool doesn't have yet are fetched from lore, one commit each:

- **kvmtool: fix build with musl.** kvmtool's master no longer builds with musl, as it now calls `pthread_attr_setaffinity_np()`, which only glibc has. Without this fix, `pkgsStatic.kvmtool`, which builds on aarch64-linux today, would stop building.
  https://lore.kernel.org/kvm/20261130220543.70217-1-mikatammi@gmail.com/
- **kvmtool: fix messages cut off with musl.** lkvm prints some numbers with `%Lu`, which musl's printf rejects, so with musl the line it prints when it starts a guest ended at `-m`.
  https://lore.kernel.org/kvm/20261128114931.68152-1-mikatammi@gmail.com/
- **kvmtool: fix invalid --vcpu-affinity being ignored.** kvmtool's master ignores a `--vcpu-affinity` CPU list that it can't parse, and runs the guest without the affinity. With this fix lkvm says what is wrong with the list, prints its usage and exits. It also rejects a list without CPUs, which before only failed when lkvm started the VCPUs.
  https://lore.kernel.org/kvm/20261206160122.39961-1-mikatammi@gmail.com/

All three fetchpatches can go once kvmtool has the fixes. Nothing depends on kvmtool.

This now matches the latest discussion on the kvm list. The musl build fix was [reviewed there](https://lore.kernel.org/kvm/aw2A2LFXowPvS4yV@raptor/), so the PR fetches the first patch of its v2 instead of v1, and that v2 has since been [reviewed and tested](https://lore.kernel.org/kvm/aw70EiGL3-GC_SyH@raptor/); the second patch of v2 is a cleanup that the package doesn't need. The `--vcpu-affinity` fix was [reviewed](https://lore.kernel.org/kvm/aw7iVxROB3oW3nzX@raptor/) too, and the last commit now fetches its v2. The branch is also rebased on master.

Built natively on x86_64-linux and aarch64-linux, and cross from x86_64-linux with `pkgsCross.aarch64-multiplatform`, `riscv32`, `riscv64` and `musl64`; `pkgsStatic.kvmtool` builds on both. On x86_64-linux I built each commit: the bump alone builds for all of these but the two with musl, and from the second commit on all of them build. `lkvm version` runs on both platforms. On x86_64-linux, lkvm from the default package, from `pkgsCross.musl64` and from `pkgsStatic` each boot the host's kernel with a small initramfs under KVM, run its init and end normally; on aarch64-linux, lkvm from the default package and from `pkgsStatic` do the same with nixpkgs' kernel. On both platforms `--vcpu-affinity 2-3` keeps the VCPU threads on those CPUs, and a list that can't be parsed or has no CPUs makes lkvm print an error and its usage and exit.

I used Claude Code (Claude Opus 5.5 and Claude Fable 5.2) in the process.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] aarch64-darwin
  - [x] riscv32-linux (cross from x86_64-linux)
  - [x] riscv64-linux (cross from x86_64-linux)
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/581013
base-commit: 78043709990c3eb8068eb8be4c2ea60bae8780d7
