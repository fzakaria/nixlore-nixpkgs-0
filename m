From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/tests/tor: pre-generate dirauth keys to avoid ifd
Date: Wed, 13 May 2026 20:22:21 +0000
Message-ID: <519900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519900
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The existing code generated the directory keys inside a derivation, and then read files from them later using `builtins.readFile` in order for clients to have the correct dirauth parameters. This causes failures with `--option allow-import-from-derivation false` and is disallowed on Hydra. Thus, we pre-generate all of the required keys for a stable dirauth identity and hardcode them in the test to avoid the need for `builtins.readFile` from a derivation.

Brought up at https://github.com/NixOS/nixpkgs/pull/518456#issuecomment-4443734627.

I don't really like this solution (having massive private keys in a test is really ugly), but it does work and I'm not really sure how else we'd avoid needing IFD/equivalent for this. If there is another solution to this, I would be *more* than happy to go with another strategy.

Edit: Apparently, I got this email when making this PR. Maybe having these keys here, even if not used anywhere, would have adverse effects for others who have a Nixpkgs fork? Unsure:

https://github.com/user-attachments/assets/7bacb8d5-19ad-45d1-915a-0a48a6e18a22

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/519900
base-commit: cfa10ed291f4fd97873d6b0b3e72609b436216b8
