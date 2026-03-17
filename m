From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] rocmPackages.composable_kernel: adjust split, fix MIOPEN_REQ_LIBS_ONLY exclusions
Date: Tue, 17 Mar 2026 01:53:42 +0000
Message-ID: <500594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500594
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

MIOPEN_REQ_LIBS_ONLY was incorrectly including unused kernels due to a str 'conv' match hitting various unneeded instances.

Not turning into upstream PR, CK is in plans to migrate to header-only usage soon™ so would be pointless churn.

The new split makes the time per shard much more even for grouped conv ops:
```
┏━ Dependency Graph:
┃    ┌─ ✔ composable_kernel-conv-7.2.0 on [3] ⏱ 4m18s
┃    ├─ ✔ composable_kernel-grouped_conv_bwd_3d2-7.2.0 on [3] ⏱ 34m34s
┃    ├─ ✔ composable_kernel-grouped_conv_bwd2-7.2.0 on [3] ⏱ 48m26s
┃    ├─ ✔ composable_kernel-grouped_conv_bwd_3d4-7.2.0 on [2] ⏱ 56m22s
┃    ├─ ✔ composable_kernel-grouped_conv_fwd2-7.2.0 ⏱ 58m44s
┃    ├─ ✔ composable_kernel-grouped_conv_bwd_3d3-7.2.0 on [2] ⏱ 1h2m12s
┃    ├─ ✔ composable_kernel-grouped_conv_bwd1-7.2.0 on [2] ⏱ 1h4m52s
┃    ├─ ✔ composable_kernel-grouped_conv_bwd_3d1-7.2.0 on [2] ⏱ 1h8m11s
┃    ├─ ✔ composable_kernel-grouped_conv_fwd_3d1-7.2.0 on [3] ⏱ 1h18m29s
┃    ├─ ✔ composable_kernel-grouped_conv_fwd1-7.2.0 ⏱ 1h24m17s
┃    ├─ ✔ composable_kernel-grouped_conv_fwd_3d2-7.2.0 on [3] ⏱ 50m30s
┃    ├─ ✔ composable_kernel-grouped_conv_fwd_3d3-7.2.0 on [3] ⏱ 41m31s
┃ ┌─ ✔ composable_kernel-7.2.0 on [1] ⏱ 41s
┃ ✔ review-shell 
```
Sadly, fwd1 is an outlier with a single instance and can't be trivially split further but it's still an improvement.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/500594
base-commit: 6f8661da7fd7796e7241ffc8acc435f17abf1d42
