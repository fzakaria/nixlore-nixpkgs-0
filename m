From: "ncaq" <ncaq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: switch-to-configuration-ng: switch fails with "Unit ... not loaded" when options of an unloaded noauto mount change
Date: Tue, 08 Dec 2026 07:11:01 +0000
Message-ID: <599095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/599095
X-GitHub-Login: ncaq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.11)

### Describe the bug

`switch-to-configuration-ng` aborts when the options of a `noauto` fstab mount change while that mount unit is not loaded in systemd.

When the options of a mount change, the mount unit is added to `units_to_reload` regardless of its state.
Before reloading, `unit_is_active` is called for each unit in that list:

https://github.com/NixOS/nixpkgs/blob/3f84b4c5005d/pkgs/by-name/sw/switch-to-configuration-ng/src/main.rs#L1015-L1035

It uses the D-Bus `GetUnit` method, which only returns units that are currently loaded.
A `noauto` mount that has never been started and that nothing depends on is garbage-collected by systemd, so `GetUnit` fails with `NoSuchUnit` and the `?` aborts the whole switch.

#490859 (fixing #398523) made the switch skip inactive mount units, but that path is only reached when `unit_is_active` succeeds, which needs the unit to be loaded.
The test added there stops a mount right before the switch, so the unit is still loaded.

The unit is also left in `/run/nixos/reload-list`, so every following switch fails in the same way, even after the fstab no longer differs.

### Steps to reproduce

1. Add a `noauto` mount for a device that is not plugged in, for example:
   ```nix
   fileSystems."/mnt/usb" = {
     device = "/dev/disk/by-label/usb";
     fsType = "exfat";
     options = [ "noauto" ];
   };
   ```
2. `nixos-rebuild switch`.
3. Change only its options, e.g. add `"nosuid"`.
4. `nixos-rebuild switch` again.

### Expected behaviour

A mount unit that is not loaded should be treated as inactive, so the switch skips reloading it and succeeds.
For example, `unit_is_active` could use `LoadUnit` instead of `GetUnit`, or treat `org.freedesktop.systemd1.NoSuchUnit` as inactive.

### Screenshots

_No response_

### Relevant log output

```console
switch-to-configuration[1812325]: Error: Failed to get unit mnt-turugi.mount
switch-to-configuration[1812325]: Caused by:
switch-to-configuration[1812325]:     Unit mnt-turugi.mount not loaded.
systemd[1]: nixos-rebuild-switch-to-configuration.service: Main process exited, code=exited, status=1/FAILURE
```

### Additional context

Workaround: remove the line of the mount unit from `/run/nixos/reload-list` and switch again, or mount the device before switching so that the unit is loaded.

I used Claude Code (Claude Opus 5.5) to investigate the cause and to draft this report. I have reviewed the report.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.66-xanmod1, NixOS, 26.11 (Zokor), 26.11.20261203.dd3cfca`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.6`

### Notify maintainers

@jmbaur

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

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
GitHub: https://github.com/NixOS/nixpkgs/issues/599095
