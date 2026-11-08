From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] zeroad{,-data,-unwrapped},spidermonkey_128: drop
Date: Sun, 08 Nov 2026 17:31:41 +0000
Message-ID: <585016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585016
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

zeroad: in the time we've been waiting for upstream to migrate off of the end-of-life spidermonkey 128, spidermonkey 140 finished its whole release cycle and is now eol. upstream's current migration efforts are *still* focused on 140: https://gitea.wildfiregames.com/0ad/0ad/pulls/9111, and have not changed status in several months. the same thing happened for spidermonkey 115: https://github.com/NixOS/nixpkgs/pull/492298. this is simply unacceptable; regardless of whether they're in a trusted context or not, one *cannot* take a dependency on something with as much attack surface and with as many vulnerability fixes released every two weeks as spidermonkey and then not do the work to keep it up-to-date. this is unfortunate, but zeroad being behind has plagued us in nixpkgs for literal years ([since 2022 at least](https://github.com/NixOS/nixpkgs/issues/157874#issuecomment-1267068533)) and it's time for that to stop.

if folks still want nix packaging for zeroad, then imo it can live outside nixpkgs. but when it's been a problem here for years, i don't think having it in nixpkgs is okay.

then, drop spidermonkey_128 because it's unused.

ref: #157874

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/585016
base-commit: f6bf1059f02576e0b913c7b49d5e4eb6dda9cc22
