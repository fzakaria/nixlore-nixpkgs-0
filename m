From: "rorosen" <rorosen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] k3s: fix prefetching of traefik charts in update script
Date: Tue, 05 Aug 2025 11:11:38 +0000
Message-ID: <431138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431138
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Things done

Lately `nix-prefetch-url` provides a hash different to what `pkgs.fetchurl` expects. This leads to automated update PRs failing with a hash mismatch (e.g. see https://github.com/NixOS/nixpkgs/pull/422171). I don't know why the hashes are different suddenly, but in fact both commands yield different store paths
```
ls -l /nix/store/qn6c3g3azp96gs845gda9wa7m5v6cwcj-traefik-crd-27.0.201+up27.0.2.tgz /nix/store/vqc4p9zy52q2gjyiv5cv16xj3zw2z8zd-traefik-crd-27.0.201+up27.0.2.tgz
-r--r--r-- 2 root root 269824  1. Jan 1970  /nix/store/qn6c3g3azp96gs845gda9wa7m5v6cwcj-traefik-crd-27.0.201+up27.0.2.tgz
-r--r--r-- 2 root root  30954  1. Jan 1970  /nix/store/vqc4p9zy52q2gjyiv5cv16xj3zw2z8zd-traefik-crd-27.0.201+up27.0.2.tgz
```
When extracted, both produce the same result but it's obvious that the two compressed files are different. For now I suggest to work around the issue by using `nix-hash` to get the hashes.

@NixOS/k3s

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

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/431138
base-commit: eea507d558037a7a1650ff6a646da47cf0756ea2
