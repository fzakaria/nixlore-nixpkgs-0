From: "demic-dev" <demic-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] Init/proton authenticator
Date: Thu, 18 Jun 2026 13:29:01 +0000
Message-ID: <532981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532981
X-GitHub-Login: demic-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi all,

Since the current [`proton-authenticator`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/pr/proton-authenticator/package.nix) package (and the official download from Proton itself) doesn't support ARM Linux and I cannot run it on my Asahi, I built it from source thanks to the [public repository](https://github.com/ProtonMail/WebClients) (same as the [AUR Repo](https://aur.archlinux.org/packages/proton-authenticator)), which, since it uses yarn+Tauri, it made it possible to create a variant for every architecture.

The configuration builds for Darwin too because it uses Tauri, but on MacOS I do not have Nix installed rn, so I am not able to test it.

@felschr, @pbek I moved the original package under `proton-authenticator-bin`, to give to the users the possibility to choose between the binary or the source compiled version, if you would like to maintain this too, let me know/add yourselves :)

~I also added a warning build-time that tell the user the original package has changed.~ I added a `longDescription` which specifies that the binary package has been moved to `proton-authenticator-bin`. I had to remove the warning or else the CI checks would fail.

Disclaimer: LLM has been used just in some process of the packaging, to help in the debug of the various errors that I was facing, but the code has been written by me.

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [x] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [x] Package update: when the change is major or breaking.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/532981
base-commit: ffd7c79872c3b728c300413b3e8d674fa7a39b71
