From: "keithxc" <keithxc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] deskport: init at 0.7.8
Date: Fri, 09 Oct 2026 08:07:35 +0000
Message-ID: <572043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572043
X-GitHub-Login: keithxc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add [DeskPort](https://github.com/keithxc/deskport), a GPL-3.0-or-later remote desktop application combining a Moonlight-based viewer and a private Sunshine host, for x86_64 Linux.

DeskPort keeps remote sessions available in the background for hide/recall, supports adaptive virtual desktop sizing and display-layout restoration on compatible compositors, device approval and session takeover, per-device settings, and opt-in clipboard sharing between desktop peers. Its HTTPS/WebRTC browser client provides video, audio and mouse/keyboard/touch input, time-based code sign-in and optional remembered browsers. Hosting requires a graphical session and separately configured capture, input and network permissions.

This submission packages the [0.7.8 stable release](https://github.com/keithxc/deskport/releases/tag/v0.7.8). The Linux viewer adds ordered fallback addresses, applies the shared minimum desktop size across host platforms, and supports the updated data-saver mode.

The package pins the desktop source to `ec4eb0861744dd04edea0ceda705c6ba9ece49b0` and the shared core to `10307719a4b139d6674eb96ebd013a8eec175b6d`, matching the [Linux release provenance](https://github.com/keithxc/deskport/releases/download/v0.7.8/PROVENANCE-linux.json). The host applies the release's Linux Nix patch series through its manifest runner. It uses Nixpkgs libdatachannel and upstream's pinned FFmpeg archive with the Vulkan backports. The viewer runs the translation tests from their new paths.

For 0.7.8, the package, host and four passthru tests evaluate for x86_64-linux on the PR base. The source-level checks cover the Linux Nix host patch series and the desktop and browser translations. The maintainer-list check and nixfmt also pass. A native rebuild and execution of the four package tests are pending for this revision. The previous 0.7.6 revision passed them on sandboxed x86_64-linux. To run them from the Nixpkgs checkout:
```console
nix build --no-link -f . deskport deskport.tests.version deskport.tests.hostIsolation deskport.tests.headlessStartup deskport.tests.packageStartup
```
Supersedes #567358, which the author account cannot reopen.

AI assistance: OpenAI Codex (GPT-6) helped prepare the packaging, verification, commit messages and PR text. The checks above use Nix, nixfmt and the release's test scripts.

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
  - [x] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/572043
base-commit: 84baeceedfa9fa83cf8158501d7fc20989f21372
