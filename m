From: "ncguilbeault" <ncguilbeault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Nixos/graphical desktop omit empty xkb options
Date: Tue, 14 Jul 2026 11:06:24 +0000
Message-ID: <541764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541764
X-GitHub-Login: ncguilbeault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`00-keyboard.conf` is generated with all four `Option` entries unconditionally, including empty ones such as `Option "XkbVariant" ""` when `services.xserver.xkb.variant` is unset (the default).

Since systemd 261, `string_is_safe()` rejects empty strings (systemd/systemd@812aa57d2c), and systemd-localed applies it to every field parsed from `00-keyboard.conf`, discarding the entire parsed X11 context when any field fails. As a result `localectl status` reports `X11 Layout: (unset)` and the `X11Layout` property on `org.freedesktop.locale1` is empty, even though the file names a valid layout.

This has a serious user-facing consequence on Plasma 6: the SDDM greeter runs `kwin_wayland --locale1`, which reads the keymap from locale1 and falls back to the `us` layout when the property is empty. Users with a non-us layout and layout-dependent characters in their password cannot log in through the display manager (TTY logins still work since the console keymap does not go through localed).

This change writes only non-empty `Option` values, which is equivalent as far as the X server is concerned and restores correct localed behavior on systemd 261. The generated file is unchanged for configurations where all four xkb settings are non-empty.

The localed regression is also reported upstream: systemd/systemd#43007.

Closes #541408.

Verification: with a minimal NixOS VM (`services.graphical-desktop.enable`, `services.xserver.xkb.layout = "gb"`, systemd 261 from this branch), `localectl status` reports `X11 Layout: gb` with this change and `X11 Layout: (unset)` without it. Rendering the generated file with an empty and a non-empty variant confirms only the empty `Option` line is dropped. This PR adds `nixosTests.localed-keyboard` covering the localed path (fails without the fix, passes with it), and the existing `keymap` tests (`azerty`, `qwertz`, `colemak`) pass against this branch, confirming the X server treats the omitted empty options the same as explicitly empty ones.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

---
GitHub: https://github.com/NixOS/nixpkgs/pull/541764
base-commit: bb21fb0c3bb13f19bd4185476bb7baecc3446efc
