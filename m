From: "bornav" <bornav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] Openshell update and rework
Date: Sat, 04 Jul 2026 16:02:57 +0000
Message-ID: <538424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538424
X-GitHub-Login: bornav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated package system from build from source to grab package from source and expose them
Added openshell-sandbox, openshell-gateway and openshell-driver-vm to the package

Moved away from compiling from source here for one main reason, we can compile the openshell base driver without issues, but the gateway, sandbox and vm-driver are using a complicated miso install pipeline, that references self build packages  that would be hard to port/maintain from nixpkgs, taking the ones that were gotten from the upstream seems like a better option

Im fine with reverting openshell base package to be build from source here, but i assume we would start having issues regarding validation when running them against gateways(assumption)

i left package changes as 2 commits, one with versions handled in the package.nix file and one as external versions.json file in case the external hashes are not something we want to go with so it can be dropped easily

added a shell script that would manage updating those hashes simpler in the future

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
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].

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
GitHub: https://github.com/NixOS/nixpkgs/pull/538424
base-commit: c8752cc7f3c4af38add23870092cd093aff4d4fc
