From: "ncguilbeault" <ncguilbeault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/graphical-desktop: empty Option values in 00-keyboard.conf break keyboard layout via localed on systemd 261
Date: Mon, 13 Jul 2026 11:34:05 +0000
Message-ID: <541408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/541408
X-GitHub-Login: ncguilbeault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

`nixos/modules/services/misc/graphical-desktop.nix` writes `/etc/X11/xorg.conf.d/00-keyboard.conf` with all four `Option` entries unconditionally, so an unset `services.xserver.xkb.variant` (the default) produces `Option "XkbVariant" ""`.

Since systemd 261, `string_is_safe()` rejects empty strings (systemd/systemd@812aa57d2c). systemd-localed applies that check to every field parsed from `00-keyboard.conf` and discards the entire parsed X11 context when any field fails, so `localectl status` reports `X11 Layout: (unset)` and the `X11Layout` property on `org.freedesktop.locale1` is empty even though the file names a valid layout.

The user-facing consequence on Plasma 6 is severe: the SDDM greeter runs `kwin_wayland --locale1`, which reads its keymap from locale1 and falls back to the `us` layout when the property is empty. Users with a non-us layout and layout-dependent characters in their password cannot log in through the display manager. TTY logins are unaffected because the console keymap is applied from `/etc/vconsole.conf` without going through localed, which makes the failure look like password corruption rather than a layout problem.

### Steps to reproduce

1. On nixos-unstable with systemd 261, enable a desktop with a display manager (e.g. `services.desktopManager.plasma6.enable = true; services.displayManager.sddm.enable = true;`) and set `services.xserver.xkb.layout = "gb"` while leaving `services.xserver.xkb.variant` at its default `""`.
2. Rebuild and run `localectl status`: it reports `X11 Layout: (unset)`.
3. Reboot: the SDDM greeter is on the `us` layout instead of `gb`.

Distilled reproducer without any NixOS module involvement, on any machine or VM with systemd 261:

1. Write `/etc/X11/xorg.conf.d/00-keyboard.conf` containing a keyboard `InputClass` section with `Option "XkbLayout" "gb"` and `Option "XkbVariant" ""`.
2. Run `localectl status`: systemd 261 reports `X11 Layout: (unset)`; systemd 260.2 reports `X11 Layout: gb`.
3. Remove the `Option "XkbVariant" ""` line: systemd 261 now also reports `gb`.

Verified in minimal NixOS VMs differing only in nixpkgs revision (d407951 with systemd 260.2 versus e7a3ca8 with systemd 261).

### Expected behaviour

`localectl status` reports the configured layout (`X11 Layout: gb`) and the SDDM greeter uses it, as was the case up to systemd 260.2. The module should not emit empty `Option` values, which serve no purpose for the X server and now break localed.

### Screenshots

N/A

### Relevant log output

```console
$ localectl status
System Locale: LANG=en_GB.UTF-8
    VC Keymap: (unset)
   X11 Layout: (unset)

$ journalctl -u systemd-localed -b   # with debug logging
systemd-localed[15000]: Got message type=method_call sender=:1.134 destination=org.freedesktop.locale1 path=/org/freedesktop/locale1 interface=org.freedesktop.DBus.Properties member=GetAll ...
systemd-localed[15000]: Keymap uk is not installed.
systemd-localed[15000]: Invalid X11 keyboard layout.

$ cat /etc/X11/xorg.conf.d/00-keyboard.conf
Section "InputClass"
  Identifier "Keyboard catchall"
  MatchIsKeyboard "on"
  Option "XkbModel" "pc104"
  Option "XkbLayout" "gb"
  Option "XkbOptions" "terminate:ctrl_alt_bksp"
  Option "XkbVariant" ""
EndSection
```

### Additional context

Root cause in systemd: localed stores each parsed value verbatim, so the empty variant is kept as an empty string rather than treated as absent. It then runs a sanity check over every value before trusting it, and since systemd/systemd@812aa57d2c that check (`string_is_safe()`) rejects empty strings. When any single value fails the check, localed discards everything it read from the file, including the valid layout, which is why the layout reads back as unset rather than merely lacking a variant. Reported upstream as [systemd/systemd#43007](https://github.com/systemd/systemd/issues/43007); systemd already has a helper (`x11_context_empty_to_null()`) that converts empty values to "not set", it just is not called on this read path.

Regardless of the upstream outcome, omitting empty `Option` lines on the nixpkgs side is a safe fix that is equivalent for the X server on every systemd version. I have a PR ready for this.

Workaround for affected users until this is fixed: override `environment.etc."X11/xorg.conf.d/00-keyboard.conf".text` with a variant of the file that omits empty `Option` entries, or boot a pre-systemd-261 generation.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.1.3, NixOS, 26.11 (Zokor), 26.11.20260711.e7a3ca8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - nixpkgs: `/nix/store/xqn9dl7vvji4mmp8h57xc39p2dp752vx-source`

### Notify maintainers

@SuperSandro2000 @K900 


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/541408
