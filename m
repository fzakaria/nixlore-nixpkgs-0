From: "PlasmaPower" <PlasmaPower@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/hyprland: wrapper drops TZDIR causing applications to fail to parse time zone
Date: Sun, 31 May 2026 01:52:51 +0000
Message-ID: <526193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/526193
X-GitHub-Login: PlasmaPower
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

Hyprland [uses a wrapper](https://github.com/NixOS/nixpkgs/blob/9ff29b46ff3d87c940380a8e2cb3d39d87081c9c/nixos/modules/programs/wayland/hyprland.nix#L93) (added in #507419) to grant the cap_sys_nice capability. However, the wrappers framework drops TZDIR (defined in [unsecvars.h](https://sourceware.org/git/?p=glibc.git;a=blob;f=sysdeps/generic/unsecvars.h;h=33755179f348dd3263c5469f7f0320bbbbea60e5;hb=refs/heads/master#l38) in glibc), which causes some applications started by Hyprland to be unable to determine the timezone. Notably, this affects all flatpak applications, as flatpak relies on TZDIR for its time zone setting. E.g. Chromium started in flatpak will use UTC time in websites as it thinks the system time is the default UTC.

### Steps to reproduce

1. `echo $TZDIR` to confirm it is set
2. Run `Hyprland` to open Hyprland
3. Inside Hyprland, open a terminal and run `echo $TZDIR` and see it is not set.
4. Alternatively, run `sudo cat /proc/$(pgrep Hyprland)/environ | tr '\0' '\n' | grep TZ` to see that the Hyprland process does not have TZDIR set.
5. (optional/downstream) Run e.g. `flatpak run --command=date org.freedesktop.Platform/x86_64/25.08` and see that it displays UTC time, whereas a normal `date` does not unless your system time is set to UTC

### Expected behaviour

While it is unclear where TZDIR should be set, out-of-the-box Hyprland+flatpak should be able to load the system time zone.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

Workaround: add `hl.env("TZDIR", "/etc/zoneinfo")` to your hyprland.lua, or `env = TZDIR,/etc/zoneinfo` if you're still on the old config format.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.33, NixOS, 26.05 (Yarara), 26.05.20260526.5246398`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - nixpkgs: `/nix/store/02l4zjy8z4rci3wy66r7fr6x2xczzcgr-source`

### Notify maintainers

@NixOS/hyprland 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/526193
