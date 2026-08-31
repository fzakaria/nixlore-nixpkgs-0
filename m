From: "kastermester" <kastermester@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gram: Add gram-extensions output
Date: Mon, 31 Aug 2026 09:40:20 +0000
Message-ID: <558314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558314
X-GitHub-Login: kastermester
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This package is needed if compiling extensions for gram. Adding this output should unlock creating packages for the extensions themselves later on, but for now it allows external experimentation for doing this outside of nixpkgs.

This is my first contribution here. I am unsure if anything else here needs to be done. I have run `nix-build -A gram` and verified that it builds.

Note that the gram-extension binary is put in `libexec/gram-extension`. I don't know if this would be the correct location, but the thought process is that it should mainly be used by other derivations and not by users that include the gram binary into their path.

I have some personal code for building extensions and setting them up in the editor config. But that code is not in a place right now where upstreaming it is doable. I may try to clean this code up for usage inside nixpkgs at a later point - but this change itself should unblock others from doing the same, while being relatively low impact.

## Things done

- Built on platform:
  - [x] x86_64-linux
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
GitHub: https://github.com/NixOS/nixpkgs/pull/558314
base-commit: ec571cb359345f9c68e54486475dc9a031966f54
