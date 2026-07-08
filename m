From: "ern775" <ern775@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] arduino-ide: build from source
Date: Wed, 08 Jul 2026 13:40:28 +0000
Message-ID: <539616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539616
X-GitHub-Login: ern775
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changed arduino-ide to building from source.
This needed a lot of different fixes everywhere, these fixes include:
- Node version upgrade to 24
- Several upgrades in package.json to get everything to work with a newer supported electron version
- Manually downloading and placing needed binaries and some other files
- Adding a `.js` file to generate some needed files mentioned also on the point before
- Some manual file edits in the buildPhase to stop some checks that otherwise cause the build to fail due to no network
- Manual packaging of the electron app

And some other small fixes as well.
I tried as best as I could to gather the fixes from existing nixpkgs packages.

It builds successfully for all 3 platforms and the basic functionality seems to work (it launches properly). However, I haven't tested the actual in-app features at all.

Right now this pr needs:
- Testers for all platforms (at the very least using some base features like connecting to a board etc.)
- Someone to review the `buildPhase`, I feel it's a little hacky as it is right now.
- A decision to be made on whether the `arduino-ide` package should use `arduino-cli` from nixpkgs or pull the pinned version on that specific IDE version from upstream arduino repos.

I will add, everything this app uses is very old, and most of it is unsupported. There's a good chance the specific fixes for upgrading dependencies could be done upstream instead.

Closes: https://github.com/NixOS/nixpkgs/issues/433319
Relevant issues: https://github.com/NixOS/nixpkgs/issues/296939, https://github.com/NixOS/nixpkgs/issues/388911
## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] aarch64-darwin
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
GitHub: https://github.com/NixOS/nixpkgs/pull/539616
base-commit: 04c786d6924749f5e8bb2f31390d3b6651c8c66f
