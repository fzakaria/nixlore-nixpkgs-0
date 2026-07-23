From: "elzorrorebelde" <elzorrorebelde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: xdg-desktop-portal: `g_get_system_data_dirs()` ignores system path under UWSM, `XDG_DESKTOP_PORTAL_DIR` workaround needed
Date: Thu, 23 Jul 2026 05:26:58 +0000
Message-ID: <544774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/544774
X-GitHub-Login: elzorrorebelde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

I noticed that running Niri with UWSM "disables" access to recording the desktop with OBS, whereas without UWSM I can capture the desktop fine.

I used an LLM to help me figure out all this as I originally had absolutely no idea why was happening; the workaround it came with solved the issue. With that in mind...

### Steps to reproduce

1. Check what g_get_system_data_dirs() returns in the portal process:

 ```bash
   cat /proc/$(pgrep -f xdg-desktop-portal | head -1)/environ | tr '\0' '\n' | grep XDG_DATA_DIRS
 ```

 2. Compare with the actual system path:

 ```bash
   ls /run/current-system/sw/share/xdg-desktop-portal/portals/
 ```

 3. Run the portal with verbose:

 ```bash
   systemctl --user stop xdg-desktop-portal
   XDG_DATA_DIRS="$XDG_DATA_DIRS" /nix/store/*xdg-desktop-portal-*/libexec/xdg-desktop-portal -v -r 2>&1 | grep "load portals from"
 ```

### Expected behaviour

Multiple load portals from lines — one per $XDG_DATA_DIRS entry that has xdg-desktop-portal/portals/ subdirectory (user profile + system path).

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

Suspected cause (acording to the LLM): The nixpkgs wrapper for xdg-desktop-portal prepends paths to XDG_DATA_DIRS via makeCWrapper --prefix. Under UWSM, `g_get_system_data_dirs()` (GLib) either truncates or
 reorders the list, dropping the original system path entries. The portal_dir directories are logged but system paths never appear — suggesting the array `g_get_system_data_dirs()`
 returns is incomplete.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.38, NixOS, 26.05 (Yarara), 26.05.20260716.4382ed2`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Determinate Nix 3.21.7) 2.34.8`
 - nixpkgs: `/nix/store/xqn9dl7vvji4mmp8h57xc39p2dp752vx-source`

### Notify maintainers

@jtojnar

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/544774
