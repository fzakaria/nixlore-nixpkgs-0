From: "james-conn" <james-conn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lensfun: update lens database
Date: Sun, 24 May 2026 00:06:55 +0000
Message-ID: <523491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523491
X-GitHub-Login: james-conn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Change Summary

- bumps the lens database to the latest version as of time of authoring
- switches to the new `generate_db.py` script
  - the previously used `lensfun_convert_db_v2_to_v1.py` script has been removed upstream and this is the new preferred method
- adds new optional `lensfunDatabases` argument which overrides the lens databases used when building the package
- changes the method used to generate the `timestamp.txt` file
  - was previously generated using `date +%s` (which is not reproducible)
  - now generated based off most recent commit timestamp

## Additional Testing Performed
- tested by using my branch as an overlay for the `lensfun` package and running darktable `5.2.1` using a lens that was not previously included in the databases packaged in `nixos-25.11`
  - the lens is now recognized by darktable and the lens correction module correctly accounted for distortion and vignetting on the lens
- running `nix-build -A lensfun --check --keep-failed` now passes successfully (it currently does not pass on `master` due to the aforementioned timestamp generation method)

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
GitHub: https://github.com/NixOS/nixpkgs/pull/523491
base-commit: 12726aa6487caecbea556dd383ac97c85b768776
