From: "NoobInTheNet" <NoobInTheNet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] insta360-wave-controller: init at 1.1.0-build7
Date: Wed, 25 Nov 2026 14:28:10 +0000
Message-ID: <593096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593096
X-GitHub-Login: NoobInTheNet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds Insta360 Wave Controller, the desktop app for the [Insta360 Wave](https://www.insta360.com/download/insta360-wave). It controls the device from the computer: marking highlights during a recording, adding screenshots, and detecting meeting software.

The package unpacks the vendor's signed and notarized `.pkg` into `$out/Applications`. The app is universal (arm64 and x86_64) and needs macOS 11 or later. `dontFixup` keeps the signature intact: `codesign --verify --deep --strict` passes and Gatekeeper still accepts it as notarized. It's unfree, so Hydra won't build it.

The download URL carries an upload hash and a build timestamp that don't follow from the version, so `passthru.updateScript` reads the vendor's download API and rewrites the whole URL. It works from 1.1.0-build3 to 1.1.0-build7 and on an up-to-date package.

The app ships its own updater, and the package leaves it enabled. An update from inside the app would install a second copy into `/Applications`.

> [!NOTE]
> AI disclosure: I wanted to manage this app declaratively, and did this work with Claude Code and its model Claude Opus 5.5 (claude-opus-5-5). The tool wrote the package and the update script, built and launched it on aarch64-darwin, and drafted this description. I have read the change and can explain it. The automation/AI policy says PR prose must not contain LLM output, so close this or ask me to rewrite the description if you prefer.

## Things done

- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/593096
base-commit: 112cb49a3a52b27690c4b67141b8dbf59daff8c2
