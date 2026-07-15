From: "qezz" <qezz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] dasel: 3.8.1 -> 3.11.2, fix version check
Date: Wed, 15 Jul 2026 21:03:52 +0000
Message-ID: <542363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542363
X-GitHub-Login: qezz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are some useful additions since 3.8.1, specifically I'm interested in `kdl` support, i.e.
```
> nix-build -A dasel

> echo 'server host="localhost" port=8080' | ./result/bin/dasel -i kdl -o kdl --root 'server.port = 9090'
server host="localhost" port=9090
```
https://github.com/TomWright/dasel/releases#release-v3.11.2

https://github.com/TomWright/dasel/compare/v3.8.1...v3.11.2

Also, `version` doesn't have the `v` prefix anymore
```
> ./result/bin/dasel version
3.11.2
```
current unstable has it
```
> nix-shell -p dasel --run "dasel version"
v3.8.1
```
## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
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
GitHub: https://github.com/NixOS/nixpkgs/pull/542363
base-commit: 338c31e07a9a50729d1206c95ceb2c37333d4594
