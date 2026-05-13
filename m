From: "purplesyringa" <purplesyringa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] {,nixos/}pqos-wrapper: remove package and module
Date: Wed, 13 May 2026 20:26:12 +0000
Message-ID: <519902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519902
X-GitHub-Login: purplesyringa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The pqos-wrapper package has been broken since the PR that added it (#263375), since the security wrapper didn't include `setgid = true` and the `/dev/cpu/*/msr` files were not granted group write permissions in udev, which is required for unprivileged users to use the program.

According to private communication with the maintainer of pqos-wrapper,

> [...] pqos-wrapper is intended for being used together with [...] BenchExec, and people should typically run this as unprivileged users. So if nobody complained so far about it being broken, there are likely no users.

[The pqos-wrapper repository](https://gitlab.com/sosy-lab/software/pqos-wrapper) has been unmaintained for four years, and the tool has recently been discovered to contain a security issue, which sounds like a good reason to drop the package:

> Could it simply be removed or somehow marked as deprecated? [...] So if nixpkgs allows it, removal would be the easiest solution. I certainly would not argue against it.

This PR does exactly that. Its sole in-tree dependent BenchExec uses pqos-wrapper as an optional dependency, so that should still work fine.

Thanks to @sylfn for preparing the body of this PR.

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
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [x] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [x] Module update: when the change is significant.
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

### `nixpkgs-review rev HEAD`
```
--------- Impacted packages on 'x86_64-linux' ---------
3 packages updated:
nixos-install-tools nixos-system-nixos-test nixpkgs-manual

1 package removed:
pqos-wrapper-unstable (†2022-01-31)

--------- Report for 'x86_64-linux' ---------
2 packages blacklisted:
nixos-install-tools tests.nixos-functions.nixos-test

1 package built:
nixpkgs-manual
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/519902
base-commit: 9720717206e5c0e3ad3065dadb23f46506eb5a9d
