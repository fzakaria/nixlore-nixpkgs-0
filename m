From: "DunkelAmber" <DunkelAmber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] arduino-app-lab: init at 0.12.0
Date: Tue, 01 Dec 2026 21:35:19 +0000
Message-ID: <596291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596291
X-GitHub-Login: DunkelAmber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds Arduino App Lab, the desktop IDE for Arduino boards with onboard
Linux (e.g. UNO Q, Ventuno Q).
Repo: https://github.com/arduino/arduino-app-lab
Documentation: https://docs.arduino.cc/software/app-lab/

Why it belongs in nixpkgs:
- It is Arduino's official GPL-3.0 desktop tool for its newer dual-brain
  boards (e.g. UNO Q) and is actively developed, with a release every few
  weeks.
- nixpkgs already ships arduino-ide and arduino-cli; as far as I could find,
  nothing covers these boards.

Notes for review:
- The Go/Wails app is built from source. The board tools it embeds
  (arduino-cli, arduino-language-server, clangd, serial/mdns discovery,
  flasher CLI) are Arduino's prebuilt binaries, pinned by hash. The app
  requires exact release-candidate versions that nixpkgs doesn't have, and
  clangd tracks an Arduino-built LLVM 22 RC. They are declared with
  sourceProvenance.
- adb (Android Debug Bridge): the app uses it to talk to the Linux system
  running on the boards. Upstream embeds Google's prebuilt platform-tools
  binary, whose license terms I could not confirm as plain Apache-2.0. Here
  it is built from source via nixpkgs' android-tools instead.
- Patch: removes the embedded package_index.tar.bz2 (the URL is unversioned,
  so its hash goes stale at every refresh). arduino-cli now fetches it on
  first run, so the first launch needs network access.
- The in-app "Learn" section is empty (its content comes from a private
  Arduino repository, also in upstream's official builds).
- meta.license lists the licenses of the bundled components.
- nix-ld is still needed for the prebuilt Arduino tools.

Tested on x86_64-linux with sandboxing: build, app launch, board detected,
package index download, core install, sketch flashed.
I could not run nixpkgs-review locally (shallow clone), so I tested with
nix-build in a sandbox instead.

AI disclosure: the package, the patch and this description were prepared
with the help of Claude Code (Claude Sonnet 5.5). I reviewed the result and
tested it on real hardware, and I will answer review comments myself.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/596291
base-commit: ef935ae7d85c4a0ddb19526b6c3451941cb335a2
