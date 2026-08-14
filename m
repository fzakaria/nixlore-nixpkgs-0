From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] rPackages.buildRPackage: fix structuredAttrs support
Date: Fri, 14 Aug 2026 18:06:26 +0000
Message-ID: <552725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552725
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not a bash expert so I did not realize that using `"--configure-args=${array[@]}"` will expand into `"--configure-args=arr0" "arr1" "arr2"`.

I intended to use `"--configure-args=${array[*]}"` which would have expanded into `"--configure-args=arr0 arr1 arr2"`.

However, this breaks if the array contains elements with spaces. So I ended up doing some escaping logic via `printf`'s `%q`

Also, I added some linebreaks into the command, expanded `-l` into `--library=` and added more quotes for the rare cases where there are spaces in the filepath.

---

This issue was causing e.g. `Rserve`, `ROracle` and `RVowpalWabbit` to not pick up both of their flags, only the first.
`Rserve` just didn't turn on the `with-client` feature.
`ROracle` actually broke, but since it was unfree, Hydra didn't build it, so we didn't know about it.
`RVowpalWabbit` is marked as broken, so it wasn't built

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].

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
GitHub: https://github.com/NixOS/nixpkgs/pull/552725
base-commit: fd8ab89e5d95beeedd1846cda95eb55c44501b26
