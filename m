From: "itzTheMeow" <itzTheMeow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] vesktop: disable_xdg_mime patch
Date: Wed, 10 Jun 2026 02:42:28 +0000
Message-ID: <530190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530190
X-GitHub-Login: itzTheMeow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds a patch for linux to vesktop to disable the `xdg-mime` command from being run on start. [[source]](https://github.com/Vencord/Vesktop/blob/61ecf66936ed5069b661306781e396edf26b1e01/src/main/utils/setAsDefaultProtocolClient.ts#L25)

This causes the `.config/mimeapps.list` file to be overwritten with the new url scheme association, which conflicts with home-manager's `xdg.mimeApps` linking.
Which causes home-manager to complain:
```
Existing file '/home/user/.config/mimeapps.list' would be clobbered
```
Since the scheme association is already in the .desktop file (#504668), I don't see a need for the desktop app to register itself as a scheme handler.
The scheme still works on my machine without being registered in mimeapps.list

This patch only applies on linux. It appears related to [this commit](https://github.com/Vencord/Vesktop/commit/0d9ca2270ce7a39566bd45b9315e72497c081527), however the issue didn't seem to appear in 25.11, only after the upgrade to 26.05.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/530190
base-commit: a9008b023ac83f2e3f94b50aba0fa5e2547e823b
