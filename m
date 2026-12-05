From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] kanidm_1_11: mark EOL
Date: Sat, 05 Dec 2026 02:05:37 +0000
Message-ID: <597761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597761
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This marks kanidm_1_11 as EoL and adds it to permittedInsecurePackages.

@jopejoe1 i know you've raised opposition to adding these to permittedInsecurePackages. I'm still opening this to at least document the procedural change and because i do thing there is an (slight) argument to be made to do it this way.

I think the argument to add it to permittedInsecurePackages comes down to upgrade paths. In general the correct course of action, when you hit an unsupported version, is of course updating. But that only works if you are coming from a version which directly precedes the currently supported version: https://kanidm.github.io/kanidm/stable/server_updates.html#supported-version-upgrades

And with the [3 month release cycle](https://kanidm.github.io/kanidm/stable/support.html#release-schedule-and-versioning) not adding it to permittedInsecurePackages would mean that it is no longer possible to have an cached upgrade path from every point in one of our release cycles to the next. And with kanidm probably often running in rather small VMs not having it cached would be quite painful.
There is an argument to be made that if you update so irregularly that it's somewhat reasonable to encounter that pain, but i also think there are scenarios where it realistically wouldn't be that bad (if you're not exposed to the internet and have somewhat trusted users).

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
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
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
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/597761
base-commit: b323ccfe3f18bbf6caee79d4cb8d16f1d819620d
