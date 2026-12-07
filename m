From: "dan-online" <dan-online@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] switch-to-configuration-ng: fix switching an automount to noauto
Date: Mon, 07 Dec 2026 15:35:21 +0000
Message-ID: <598806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598806
X-GitHub-Login: dan-online
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Switching a filesystem from `x-systemd.automount` to `noauto` crashes the switch if the mount isn't active:
```
Error: Failed to get unit testauto.mount

Caused by:
    Unit testauto.mount not loaded.
```
Only the options change, so the mount gets queued for a reload in `/run/nixos/reload-list`. After the daemon reload nothing references the inactive mount anymore, so systemd unloads it and `GetUnit` in `unit_is_active` errors out. Reruns read `reload-list` back in and fail the same way until the entry's removed by hand. The Perl version used `ListUnitsByNames` here, which doesn't error on unloaded units.

Changes:
- `unit_is_active` uses `LoadUnit`, so an unloaded unit just reports as inactive
- Stops the old `.automount` when an entry stops being one. I hit this on a removable drive, the automount stayed active until I stopped it myself
- Fixes the error message in `unit_is_active`, it said `ExecMainStatus` but reads `ActiveState`

Switch test now goes automount -> noauto -> automount. It fails at the noauto step without the fix, and `switchTest-basics`, `switchTest`, `switchTest-units`, `switchTest-user` and `activation-template-dropin` all pass with it.

Let me know if there's anything else you need as this is my first PR :smile:

cc @jmbaur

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
  - [x] [Package tests] at `passthru.tests`.
    - `switchTest-basics`, `switchTest`, `switchTest-units`, `switchTest-user`, `activation-template-dropin`
  - [x] [NixOS tests] in [nixos/tests].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/598806
base-commit: 721a69b3efd7b1bfaa1884a1954aa8d034ddc777
