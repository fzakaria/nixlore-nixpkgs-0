From: "0x57e11a" <0x57e11a@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] nixos/stalwart: update module for 0.16/1.0+
Date: Thu, 13 Aug 2026 03:24:38 +0000
Message-ID: <552103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552103
X-GitHub-Login: 0x57e11a
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's currently Stalwart packages for 0.16 and 1.0, but no support for those in the module. This PR both:
- ...refactors the module so that for versions 0.16/1.0+:
  - `services.stalwart.settings` is generated into the basic `config.json` db config file (the only file-based config 0.16+ has), instead of a `config.toml`, which causes errors.
  - there is config for 0.16+'s env vars and credentials
- ...inits `stalwart.provision`, which makes it easy to configure the full range of singletons and objects. Additionally, the script that ensures ID definitions and references within the plan are ordered properly, and also does typechecking at build time to ensure the config is well-formed.

There is a NixOS test included, and it is already managing a production Stalwart instance.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].
- Nixpkgs Release Notes
  - [ ] ~~Package update: when the change is major or breaking.~~\
    The changes are backwards-compatible.
- NixOS Release Notes
  - [x] Module addition: when adding a new NixOS module.\
    The addition of `stalwart.provision` was noted in the New Modules section.
  - [x] Module update: when the change is significant.
    The update to the database configuration options was noted
- [x] Fits [CONTRIBUTING.md], [nixos/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].\
  No LLMs were used in this PR.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/552103
base-commit: 4a2de95d657c444b2d21f8ce9dd7d7c490aae2d8
