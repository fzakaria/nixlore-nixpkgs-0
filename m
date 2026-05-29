From: "TermoZour" <TermoZour@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] idplug-classic: init at 4.5.0
Date: Fri, 29 May 2026 08:07:45 +0000
Message-ID: <525474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525474
X-GitHub-Login: TermoZour
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The goal of this package is to provide the pkcs#11 .so used by IDPLUGMANAGER app from MAI in order to sign documents using the Romanian EID card.

Homepage: https://hub.mai.gov.ro/aplicatie-cei

The .so used for NSS is extracted from the official .deb provided by MAI.

The package also provides a script based on [eid-mw](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/ei/eid-mw/eid-nssdb.in) package which will install the .so and certificate files to their correct places so they can be used by other programs.

I could not find a license in the .deb file provided by MAI nor a restriction of redistributing the package from the MAI portal. When building, everything is fetched directly from the MAI portal so I am not sure if this counts as redistributing the package or not.

I tried to package the entire program but I couldn't get it to communicate with the EID. I will test on an Ubuntu VM and see if maybe the GUI has a bug in it or not.

I did not know how the entire OpenSC and NSS system works or how Okular renders PDFs. The entire project started from a "_How can I sign a pdf using Okular on KDE using my Romanian EID card?_" kind of prompt. Code was mostly taken from eid-mw but adapted for my usecase.

Assisted-by: Claude Sonnet 4.6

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
GitHub: https://github.com/NixOS/nixpkgs/pull/525474
base-commit: 104a8429243c48e4ff1a426372192b59c1933fcf
