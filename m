From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] frawk: fix build
Date: Wed, 12 Nov 2025 12:00:25 +0000
Message-ID: <460908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460908
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream squash-merged the original [PR](https://github.com/ezrosent/frawk/pull/120).

We cannot use the resulting commit directly because it includes Cargo.toml changes. Additionally, using the `fetchpatch` `includes/excludes` inputs is not possible, as the merged commit modifies the same file at multiple locations.

I avoided using direct GitHub URLs in this PR to follow the [policy](https://github.com/NixOS/nixpkgs/blob/b950bd29f73327c58318f890e76ce127c44bbdca/pkgs/README.md?plain=1#L650-L652) against unmerged commits.

Consequently, I prefer vendoring a patch file over using a [direct GitHub URL](https://github.com/ezrosent/frawk/commit/ad649637b9a1c8ac1fdae72bdc3ccd12f04b5800.patch?full_index=1).
I also considered updating this package to the unstable version. However, The [crate](https://crates.io/crates/frawk/versions) isn't updated, and the Cargo.lock in the GitHub repository is also not updated.

After this change
```console
> ./result/bin/frawk -F',' 'NR>1 { SUM+=$2 } END { print SUM }' <<EOF
Item,Quantity
Carrot,2
"The Deluge: The Great War, America and the Remaking of the Global Order, 1916-1931",3
Banana,4
EOF
6

> ./result/bin/frawk -i csv 'NR>1 { SUM+=$2 } END { print SUM }' <<EOF
Item,Quantity
Carrot,2
"The Deluge: The Great War, America and the Remaking of the Global Order, 1916-1931",3
Banana,4
EOF
9
```
ZHF: #457852
```console
> hydra-check frawk
Build Status for nixpkgs.frawk.x86_64-linux on jobset nixos/trunk-combined
https://hydra.nixos.org/job/nixos/trunk-combined/nixpkgs.frawk.x86_64-linux
✖ (Failed)  frawk-0.4.8  2025-11-11  https://hydra.nixos.org/build/310376569
✖ (Failed)  frawk-0.4.8  2025-10-10  https://hydra.nixos.org/build/308816103
✖ (Failed)  frawk-0.4.8  2025-09-11  https://hydra.nixos.org/build/306894085
✖ (Failed)  frawk-0.4.8  2025-08-25  https://hydra.nixos.org/build/305573367
✔           frawk-0.4.8  2025-07-26  https://hydra.nixos.org/build/303352284
```
## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] x86_64-darwin
  - [x] aarch64-darwin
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

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/460908
base-commit: 46b0dd908b18786a889d3fa37caf8352636fffc4
