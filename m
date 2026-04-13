From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ceph: fully vendored rocksdb
Date: Mon, 13 Apr 2026 18:43:15 +0000
Message-ID: <509666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509666
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since rocksdb 7.10 breaks Ceph, but is also the latest 7.x version *nixpkgs* packages, we need to get 7.9. We are vendoring this as a full copy as we should not be vendoring using `overrideAttrs` as per [pkgs/README.md](https://github.com/nixos/nixpkgs/blob/master/pkgs/README.md#overrideattrs-and-overridepythonattrs).

This commit does not change the derivation of rocksdb due to the exact copy. *ceph-rocksdb* evaluates to `f6q6w6pxalgv1mdjxv67vkg8i986y7k1-rocksdb-7.9.2` before and after.
```bash
nix eval --impure --raw --expr '((import ./. {}).ceph.overrideScope (_: _: {})).ceph-rocksdb'
```
---

Above is the commit message verbatim.

This resolves the [*overrideAttrs* discussion from the Ceph Tentacle PR](https://github.com/NixOS/nixpkgs/pull/494583#discussion_r3070631445) without changing the eval.

I did cut the testing somewhat short due to the unchanged hash.

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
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
GitHub: https://github.com/NixOS/nixpkgs/pull/509666
base-commit: 6ec42e52dfdf68c91ee67658a2ed8667438fc099
