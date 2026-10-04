From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] linux: increase NR_CPUS from 384 -> 512
Date: Sun, 04 Oct 2026 22:07:26 +0000
Message-ID: <570302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570302
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

NR_CPUS=384 was introduced in 2016 (1cd7dbc00b82d1a0d92dbdb4905cb9c48c6860ff).

meanwhile, AMD ships individual CPUs with as many as 384 logical CPUs (EPYC 9965) and supports dual-socket use of those (i.e. 768 logical CPUs).

768 would seem a reasonable default, then, except that without enabling additional settings, we can only rely on the kernel supporting 512. 512 remains an improvement for any dual-socket 256 cpu user, at least.

mainline Kconfig docs for NR_CPUS reads [1]:

> config NR_CPUS
> 	int "Maximum number of CPUs" if SMP && !MAXSMP
> 	range NR_CPUS_RANGE_BEGIN NR_CPUS_RANGE_END
> 	default NR_CPUS_DEFAULT
> 	help
> 	  This allows you to specify the maximum number of CPUs which this
> 	  kernel will support.  If CPUMASK_OFFSTACK is enabled, the maximum
> 	  supported value is 8192, otherwise the maximum value is 512.  The
> 	  minimum value which makes sense is 2.
>
> 	  This is purely to save memory: each supported CPU adds about 8KB
> 	  to the kernel image.

1: https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/tree/arch/x86/Kconfig?id=v7.2#n1036

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/570302
base-commit: 817508844f72507db4f946bde55aa47904cd52fb
