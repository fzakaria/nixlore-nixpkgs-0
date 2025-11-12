From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] prow: 0-unstable-2024-08-27 -> 0-unstable-2025-11-09
Date: Wed, 12 Nov 2025 14:46:57 +0000
Message-ID: <460953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460953
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/kubernetes-sigs/prow/compare/195f38540f39dd3ec95ca2d7086487ec19922e61...98a0c9d48d175803e1c616b856f39362011abef3

There are no changes in the subdirectory names directly in `cmd/`.

https://github.com/kubernetes-sigs/prow/tree/195f38540f39dd3ec95ca2d7086487ec19922e61/cmd
https://github.com/kubernetes-sigs/prow/tree/98a0c9d48d175803e1c616b856f39362011abef3/cmd
```bash
diff \
 <(curl -s "https://api.github.com/repos/kubernetes-sigs/prow/contents/cmd?ref=195f38540f39dd3ec95ca2d7086487ec19922e61" | jq -r '.[] | select(.type=="dir") | .name' | sort) \
 <(curl -s "https://api.github.com/repos/kubernetes-sigs/prow/contents/cmd?ref=98a0c9d48d175803e1c616b856f39362011abef3" | jq -r '.[] | select(.type=="dir") | .name' | sort)
```
I kept `cmd/external-plugins` in this PR.
```
no Go files in /nix/var/nix/builds/nix-12248-1596523997/source/cmd/external-plugins
```
ZHF: #457852
```console
> hydra-check prow
Build Status for nixpkgs.prow.x86_64-linux on jobset nixos/trunk-combined
https://hydra.nixos.org/job/nixos/trunk-combined/nixpkgs.prow.x86_64-linux
✖ (Failed)  prow-0-unstable-2024-08-27  2025-11-11  https://hydra.nixos.org/build/310439333
✖ (Failed)  prow-0-unstable-2024-08-27  2025-10-10  https://hydra.nixos.org/build/308878226
✖ (Failed)  prow-0-unstable-2024-08-27  2025-09-11  https://hydra.nixos.org/build/306957875
✔           prow-0-unstable-2024-08-27  2025-08-25  https://hydra.nixos.org/build/305639236
✔           prow-0-unstable-2024-08-27  2025-07-27  https://hydra.nixos.org/build/303415062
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

cc: @kalbasit

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/460953
base-commit: c8ccb6b2b85e5e6ba2acb7dc2876e5d1a7570c82
