From: "TornaxO7" <TornaxO7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] nixos/crowdsec: refactor architecture
Date: Fri, 26 Sep 2025 10:33:59 +0000
Message-ID: <446307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446307
X-GitHub-Login: TornaxO7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR should just refactor the `crowdsec` module. It's almost a total rewrite. So I recommend just to look at the new file instead of the diff.

Alright, so after looking a bit through the code, I've got the following suggestion:
- I'd like to merge [services.crowdsec.localConfig](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/security/crowdsec.nix#L66) with [services.crowdsec.settings](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/security/crowdsec.nix#L402) into one `config` attribute or something similar because in my opinion it's really confusing to have to "config" attributes.
- ~~The [generated config file](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/security/crowdsec.nix#L500) should be ~~written~~ symlinked to the default path (`/etc/crowdsec/config.yaml`) which should fix https://github.com/NixOS/nixpkgs/issues/445337~~
- I'd remove the `services.crowdsec.settings.capi` and `services.crowdsec.settings.lapi` since the user can set them through `services.crowdsec.settings.general`.

Feel free to share your thoughts on my suggestions!

Closes https://github.com/NixOS/nixpkgs/issues/473707
Closes https://github.com/NixOS/nixpkgs/issues/469519
Closes https://github.com/NixOS/nixpkgs/issues/459224
Closes https://github.com/NixOS/nixpkgs/issues/458206
Closes https://github.com/NixOS/nixpkgs/issues/445342
Closes https://github.com/NixOS/nixpkgs/issues/445337

## Things done

- Built on platform:
  - [x] x86_64-linux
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
GitHub: https://github.com/NixOS/nixpkgs/pull/446307
base-commit: 973d9e68535b86ef67bc82e31a0b86d648844fa8
