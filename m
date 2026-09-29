From: "FlorianFranzen" <FlorianFranzen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] lebiniou: init at 3.67.0
Date: Tue, 29 Sep 2026 12:40:37 +0000
Message-ID: <568240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568240
X-GitHub-Login: FlorianFranzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds [Le Biniou](https://biniou.lenain.info/) 3.67.0, a music visualization / VJing tool, split into `lebiniou` and `lebiniou-data` as Debian and Flathub do. Sources come from GitLab; the old `biniou.net` homepage is dead, so `meta.homepage` points at `biniou.lenain.info` like Debian's packaging.

All library dependencies were already in Nixpkgs, including `ulfius`, `yder` and `orcania` at exactly the versions the Flatpak manifest pins.

One thing needed handling:

* **Data paths are compile-time.** `-d/--datadir` exists, but the web interface path (`DEFAULT_VUEDIR`) is baked in with no runtime override, so `postInstall` uses `lndir` to merge `lebiniou-data` into `$out/share/lebiniou`, alongside the few files `lebiniou` installs there itself. This also makes the data a proper runtime dependency.

`xdg-utils` is wrapped onto `PATH` because the web interface — the main way to drive Le Biniou — is opened with `system("xdg-open ...")`. It is suffixed rather than prefixed so a desktop session's own, better integrated `xdg-open` keeps precedence.

### Usage statistics are opted out of by default

On exit Le Biniou POSTs to `https://stats.biniou.net/red/stats`. Besides counters, the payload carries full `uname(2)` output — including **`nodename`, the machine's hostname** — plus the OS and kernel release. The wrapper therefore passes `--no-statistics` by default, following the precedent of `aws-sam-cli` and `dioxus-cli`; `lebiniou.override { enableTelemetry = true; }` restores the behaviour Debian and Flathub ship. Happy to drop this if reviewers would rather match them.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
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
- [x] Follows the [automation/AI policy].

Ran upstream's own autopkgtest scenario headlessly (`-o mp4` over the bundled FLAC): encodes a valid 138s H.264 + MP3 file, so plugins `dlopen` and images, colormaps and sequences all resolve. `ldd` is clean on the binary and plugins.

Also run non-headless in a real graphical session, where the SDL2 output and the web interface work as intended. The webcam plugins are the one part still untested.

Assisted-by: Claude Code (Claude Opus 5)

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/568240
base-commit: a23feeb6ccf4267e0d7ea8295529b22431ce63a0
