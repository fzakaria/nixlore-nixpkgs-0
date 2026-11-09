From: "MayCXC" <MayCXC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gitlab-runner: fix build on aarch64
Date: Mon, 09 Nov 2026 13:45:31 +0000
Message-ID: <585472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585472
X-GitHub-Login: MayCXC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hydra's aarch64-linux and aarch64-darwin builds of gitlab-runner 19.5.2 fail in the check phase, so neither platform has a cached build (for example https://hydra.nixos.org/build/352371088):
```
executors/kubernetes/steps_pod_test.go:487:17: undefined: mustCreateResourceList
executors/kubernetes/suspend_test.go:85:9: undefined: newTestExecutorWithKubeClient
executors/kubernetes/suspend_test.go:184:35: undefined: hasDelete
```
On platforms other than x86_64 the package removes `executors/kubernetes/kubernetes_test.go` and `overwrites_test.go`, and since 19.5.2 other tests in that package call helpers defined in `kubernetes_test.go`.

With both files kept, the whole check phase on aarch64-darwin fails one subtest: `TestPrepare/autoset_helper_arch_and_os_on_non_windows_does_not_need_windows_kernel_version` expects the x86_64 helper image, while autoset picks the build platform's architecture. This keeps the files and skips that subtest on platforms other than x86_64 through `checkFlags`, as the manual's [Skipping tests](https://nixos.org/manual/nixpkgs/unstable/#ssec-skip-go-tests) section describes. On x86_64-linux the derivation differs only by an empty `checkFlags`.

The 19.5.3 update in #585309 leaves `executors/kubernetes` untouched, so it fails the same way without this, as does the 26.05 backport in #582160.

Assisted by multiple tools and models. I reviewed the change and the build results. The aarch64-linux build ran in a container without nix's sandbox.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
  - [x] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/585472
base-commit: 8dd336bdc465c093311ad184b5134be6d372d796
