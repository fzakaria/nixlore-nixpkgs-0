From: "hectorgray" <hectorgray@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] positron-bin: fix launchers and libsecret loading (Linux)
Date: Thu, 08 Oct 2026 07:03:04 +0000
Message-ID: <571625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571625
X-GitHub-Login: hectorgray
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Make `libsecret` available at runtime

Noticed when I got an error while logging in to GitHub. I can't reproduce that one directly, but currently without this fix a fresh install of Positron in my machine gets:

"You're running in a GNOME environment but the OS keyring is not available for encryption. Ensure you have gnome-keyring or another libsecret compatible implementation installed and running."

We should also consider whether `libsecret` needs to remain in `buildInputs`.

## Use wrapper in desktop entry

When trying to wrap Positron with `R_LIBS_SITE`, I saw that the desktop entry doesn't find env vars. As I understand it, `.positron-wrapped` is actually the original executable which is pretty confusing.

This shows up in several ways, the simplest one to verify is Positron offering "Download Updates" despite the `disable-updates` flag.

## Use upstream CLI launcher

Currently the CLI ignores flags (e.g. `--version`) and simply open the app. This makes it so we use upstream's shim. The change requires appending rather than prepending `--disable-updates`, otherwise Node.js would try to use it.

## Note

I've been running this setup for ~1-2 months, I haven't seen any issues with it. If it makes it easier to test, the fixes applied through `overrideAttrs` are available here: `nix shell github:hectorgray/r2nix#positron-bin`.

Not sure if Darwin could use similar changes, I can only test on `x86_64-linux`. Please let me know if you have any comments :)

## Things done

- Built on platform:
  - [X] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [X] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [X] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [X] Follows the [automation/AI policy].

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
GitHub: https://github.com/NixOS/nixpkgs/pull/571625
base-commit: d43e1bbdbf91f16a6603d4aed946c6c21286294c
