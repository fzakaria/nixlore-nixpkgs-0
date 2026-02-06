From: "Naxdy" <Naxdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] linphonePackages: update linphone-sdk + linphone-desktop, fix source fetching
Date: Fri, 06 Feb 2026 13:47:59 +0000
Message-ID: <487626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487626
X-GitHub-Login: Naxdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Finally managed to improve the source fetching for `linphone-sdk` a bit:

- it now uses `fetchFromGitHub` pointed at BC's [GitHub mirror](https://github.com/BelledonneCommunications/linphone-sdk) instead of their Gitlab, since their self-hosted instance is extremely aggressive when it comes to rate-limiting / throttling
- we also explicitly avoid fetching `external` submodules, since everything we need is either contained within nixpkgs itself (e.g. openssl, sqlite), or is packaged as a `bc-` derivation inside the `linphonePackages` scope
- we also constrain submodule fetching to 1 job, since some submodules are still hardcoded to BC's Gitlab (as of `linphone-sdk` 5.4.85 this only applies to 1 submodule)

This PR also updates `linphone-sdk` to 5.4.85 and `linphone-desktop` to 6.1.0. As part of this, `linphone-desktop` and `mediastreamer2` are now built with Qt6 instead of Qt5.

I successfully dialed & recorded a regular SIP call (in `.wav` format) using this build, but I'd be very thankful for anyone testing out the **build** of the app. You don't have to actually use the app, just make sure it builds. If there are any issues with fetching the source, I'd like to catch them _before_ this is merged.

### Known Issues

- the "current call" label is in French; this is because that particular string is hardcoded, and is not a packaging issue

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
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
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

As a final note, I'm planning to backport both the source fetching fix, as well as the update to `linphone-sdk` together with an update to Linphone 5.3.3 to `25.11` once this is merged.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/487626
base-commit: db3b55dbb59ab7a824c6843b94dacbe12907a070
