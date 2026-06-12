From: "PassiveLemon" <PassiveLemon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] wivrn: 26.2.3 -> 26.6.1
Date: Fri, 12 Jun 2026 16:34:50 +0000
Message-ID: <531078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531078
X-GitHub-Login: PassiveLemon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bumped WiVRn version and added necessary dependencies

<strike>Something to note is the `GIT_COMMIT` and `GIT_DESC` cmake flags. They expect the full commit hash and the short (8 char long) respectively and normally these would be automatically determined from the cmake file [here](https://github.com/WiVRn/WiVRn/blob/master/cmake/GitVersion.cmake) but I tested with git in both nativeBuildInputs and buildInputs but neither was able to resolve the commit hashes.

I've got it to build by just plugging in our release version but I'm unsure of any potential side-effects to this and I have not tested the server because I would like to figure out what we want to do about this before then. Do we want to hard-code a commit hash and fill these flags with the expected information? Maybe there's a different way to automatically get the hashes?</strike>

<strike>Another thing we might be able to include in this PR is https://github.com/NixOS/nixpkgs/issues/514926. I had tested it and didn't encounter any issues but I didn't experience the issues that prompted adding the toolkit in the first place.</strike>

Fixes https://github.com/NixOS/nixpkgs/issues/514926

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
GitHub: https://github.com/NixOS/nixpkgs/pull/531078
base-commit: 465e51a9cc246b8000f3c65c0e0afd462641c0e6
