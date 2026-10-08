From: "81reap" <81reap@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] git: read system config from /etc on Darwin
Date: Thu, 08 Oct 2026 01:49:53 +0000
Message-ID: <571580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571580
X-GitHub-Login: 81reap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

git on Darwin read its system config only from its own store path, so `/etc/gitconfig` and `/etc/gitattributes` had no effect.

The keychain default stays in `$out/etc/gitconfig` and includes `/etc/gitconfig` so the config can override it, as proposed by Apple for distributor defaults: https://lore.kernel.org/git/63687F17-1BC5-40B4-9708-EACFFEEFCB57@apple.com/

This changes nothing on Linux, since the git package ships no default settings. On Darwin, git now correctly reads `/etc`.

Fixes: https://github.com/NixOS/nixpkgs/issues/93784

Assisted-by: Claude-Code Claude Opus 5.5

## Things done

- Built on platform:
  - [x] x86_64-linux
```bash
$ nix-build -A git -A gitMinimal --no-out-link
/nix/store/kvm9zjwyjg3k6sf9xi69j29wfkc46vlm-git-2.56.1
/nix/store/wgla9n0jpgn3pnm7fs1n86578rzvj7pq-git-minimal-2.56.1
```
  - [ ] aarch64-linux
  - [x] aarch64-darwin
```bash
~/Desktop/nixpkgs/ > nix-build -A git -A gitMinimal --no-out-link
/nix/store/ymrif78bwsl5gvz23klfnzlw686hiza1-git-2.55.0
/nix/store/dyp4dq41caf77h5slwzq9pamdjq5wvlx-git-minimal-2.55.0
```- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
```bash
~/Desktop/nixpkgs/ > nix-build -A git.tests.system-config-paths -A gitMinimal.tests.system-config-paths --no-out-link
/nix/store/p9ydds4m71ks3z5k47yqzn99j9ayvq6r-git-system-config-paths
/nix/store/44d89qx5ca49jgkkhgnqcm6ymr0vwpjb-git-system-config-paths
```
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
```bash
# darwin
~/Desktop/nixpkgs/ > nix run nixpkgs#nixpkgs-review -- pr 571580 -p git -p gitMinimal --token "$(gh auth token)" --print-result

[...]

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/571580
--------- Report for 'aarch64-darwin' ---------
2 packages built:
git gitMinimal

Logs can be found under:
/Users/praybh/.cache/nixpkgs-review/pr-571580/logs

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 571580 --package gitMinimal --package git`
Commit: `2160610f9a77e7b892a9339e3f03e0bea8d17cf7`

---
### `aarch64-darwin`
<details>
  <summary>:white_check_mark: 2 packages built:</summary>
  <ul>
    <li>git</li>
    <li>gitMinimal</li>
  </ul>
</details>


$ /nix/store/nz903c5c4kdlr0ccvyyllwhbsh1pg83b-nix-2.34.8+1/bin/nix-shell --argstr local-system aarch64-darwin --argstr nixpkgs-path /Users/praybh/.cache/nixpkgs-review/pr-571580/nixpkgs --argstr nixpkgs-config-path /tmp/tmpngzuy1ew.nix --argstr attrs-path /Users/praybh/.cache/nixpkgs-review/pr-571580/attrs.nix --nix-path 'nixpkgs=/Users/praybh/.cache/nixpkgs-review/pr-571580/nixpkgs nixpkgs-overlays=/tmp/tmpp39ttbb3' /nix/store/5h0bwa0l30w3a1wk4lgyxn86z1d5vh7n-nixpkgs-review-3.9.0/lib/python3.13/site-packages/nixpkgs_review/nix/review-shell.nix
```
```
# nixos
~/Desktop/nixpkgs]$ nix run nixpkgs#nixpkgs-review -- pr 571580 --systems x86_64-linux --token "$(gh auth token)" --print-result

[...]

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/571580
--------- Report for 'x86_64-linux' ---------
2 packages blacklisted:
nixos-install-tools tests.nixos-functions.nixos-test

1 package built:
nixpkgs-manual

Logs can be found under:
/home/reap/.cache/nixpkgs-review/pr-571580/logs

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 571580`
Commit: `2160610f9a77e7b892a9339e3f03e0bea8d17cf7`

---
### `x86_64-linux`
<details>
  <summary>⏩ 2 packages blacklisted:</summary>
  <ul>
    <li>nixos-install-tools</li>
    <li>tests.nixos-functions.nixos-test</li>
  </ul>
</details>
<details>
  <summary>✅ 1 package built:</summary>
  <ul>
    <li>nixpkgs-manual</li>
  </ul>
</details>


$ /run/current-system/sw/bin/bash
```
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
```bash
~/Desktop/nixpkgs/ > G=$(nix-build -A git --no-out-link)
~/Desktop/nixpkgs/ > env -u GIT_CONFIG_SYSTEM $G/bin/git var GIT_CONFIG_SYSTEM
/etc/gitconfig
~/Desktop/nixpkgs/ > env -u GIT_CONFIG_SYSTEM $G/bin/git var GIT_ATTR_SYSTEM
/etc/gitattributes

~/Desktop/nixpkgs/ > D=$(nix-instantiate --eval --raw -A git.defaultSystemConfig)
~/Desktop/nixpkgs/ > cat $D
[credential]
  helper = osxkeychain
~/Desktop/nixpkgs/ > nix-instantiate --eval -A gitMinimal.defaultSystemConfig
null

~/Desktop/nixpkgs/ > $G/bin/git --version
git version 2.55.0
~/Desktop/nixpkgs/ > cd /tmp && $G/bin/git init -q test-repo && cd test-repo
/tmp/test-repo/ > $G/bin/git -c user.name=t -c user.email=t@t commit -q --allow-empty -m test
/tmp/test-repo/ > $G/bin/git log --oneline
d986ec8 (HEAD -> master) test
```
- Nixpkgs Release Notes
  - [x] Package update: when the change is major or breaking.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/571580
base-commit: 6ff38d7691af846afac42560211eac19a88ae251
