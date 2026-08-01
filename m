From: "dniku" <dniku@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] deluge: fix certificate generation with PyOpenSSL 26
Date: Sat, 01 Aug 2026 10:06:59 +0000
Message-ID: <548035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548035
X-GitHub-Login: dniku
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream change: https://github.com/deluge-torrent/deluge/pull/514

PyOpenSSL 26 removed `OpenSSL.crypto.X509Req`, causing Deluge 2.2.0 to fail when generating TLS certificates for a fresh configuration. Backport the proposed upstream fix to use `cryptography` and declare it as a direct dependency.

The failure can be reproduced on the unmodified base revision using a fresh configuration directory:
```console
$ config_dir="$(mktemp -d)"
$ nix run 'github:NixOS/nixpkgs/9a314239649d405e57dae2d0640b9df93f608dda#deluged' -- \
    --do-not-daemonize \
    --config "$config_dir"
...
Unable to start deluged: module 'OpenSSL.crypto' has no attribute 'X509Req'
```
With this change, certificate generation succeeds and the existing `deluged.tests.deluge` integration test passes.

Assisted by OpenAI Codex (gpt-5.6-sol-xhigh).

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

All of the following works:
```console
$ nix build .#deluged .#deluge-gtk
$ nix build .#deluged.tests.deluge
$ nix run .#deluged -- --version
$ nix run .#deluge-gtk -- --version
$ nix shell .#deluge-gtk --command deluge-web --version
$ nix shell .#deluge-gtk --command deluge-console --version
```
`nixpkgs-review` successfully built both affected packages:
```console
$ nixpkgs-review rev HEAD \
    --branch 9a314239649d405e57dae2d0640b9df93f608dda \
    --package deluged \
    --package deluge-gtk \
    --no-shell
--------- Report for 'x86_64-linux' ---------
2 packages built:
deluge-gtk deluged
```
The generic `deluge` launcher fails because `setuptools` is unavailable at runtime. This is a pre-existing bug:
```console
$ nix shell .#deluge-gtk --command deluge --version
# or
$ nix shell 'github:NixOS/nixpkgs/9a314239649d405e57dae2d0640b9df93f608dda#deluge-gtk' --command deluge --version
# Both print:
# ...
pkg_resources.DistributionNotFound: The 'setuptools' distribution was not found and is required by the application
```
This is why the all-binaries checkbox is left unchecked.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/548035
base-commit: 9862445ea9b341abca910a29a4a5560dc9a60abb
