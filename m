From: "BaptTF" <BaptTF@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] hyneview: init at 4.6.2
Date: Mon, 24 Nov 2025 02:44:06 +0000
Message-ID: <464441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464441
X-GitHub-Login: BaptTF
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hyneview: init at 4.6.2

This PR adds `hyneview`, a network visualization tool used within the DIATEAM Cyber Range ecosystem.

### Packaging Notes

The upstream source is a proprietary AppImage (`unfree`) that presents challenges on a modern NixOS stack. It bundles ancient versions of core libraries that conflict with the environment provided by `appimageTools`.

To resolve runtime crashes and rendering issues, this derivation implements the following:

1.  **Runtime Fixes (`LD_PRELOAD`):**
    Running the AppImage natively resulted in crashes due to version mismatches (e.g., `symbol lookup error: undefined symbol: g_task_set_static_name`).
    I used `LD_PRELOAD` to force the application to load the system's `glib`, `gio`, `gmodule`, and `util-linux` (libmount) instead of the bundled outdated versions.

2.  **Font Configuration:**
    The application relies on specific fonts (IBM Plex) which are not visible inside the FHS environment by default. A custom `fonts.conf` is generated and injected via `FONTCONFIG_FILE` to fix Pango rendering warnings and invisible text.

3.  **Desktop Entry:**
    Since the AppImage contents are difficult to extract cleanly to retrieve the original resources, I used `makeDesktopItem` to generate a standards-compliant desktop entry, installed via `extraInstallCommands`.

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

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/464441
base-commit: 35ef913c3cc918af453bbb2bb7473fefa6766d22
