From: "cyrneko" <cyrneko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?xdg-desktop-portal:_x-d-p_does_not_acquire_OpenURI_=E2=86=90?= =?utf-8?q?=E2=86=92_AppChooser_unless_restarted?=
Date: Tue, 16 Jun 2026 21:38:01 +0000
Message-ID: <532476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/532476
X-GitHub-Login: cyrneko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

In some circumstances, `xdg-desktop-portal` will not properly connect with portal providers (in my case `-gtk`) to provide OpenURI within sandboxes. Specifically, it fails to find available `AppChooser` interfaces over D-Bus unless it is manually restarted using `systemctl restart --user xdg-desktop-portal`.

### Steps to reproduce

1. Build a configuration with Pantheon, KDE Plasma or another desktop (I personally experience this with Pantheon)
2. Use `ashpd-demo` to invoke the OpenURI portal (`org.freedesktop.portal.OpenURI`)
3. Observe error
4. Restart user-service `xdg-desktop-portal.service`
5. Try again
6. URI is opened as expected

### Expected behaviour

xdg-desktop-portal should correctly connect to `org.freedesktop.portal.impl.AppChooser` interfaces on the first try / when `graphical-session.target` is reached.

### Screenshots

N/A

### Relevant log output

```console
N/A; I've not been able to make `xdg-desktop-portal` run with `--verbose` inside the systemd unit, as setting `systemd.user.services."xdg-desktop-portal".serviceConfig.ExecStart` results in a Systemd error that `ExecStart` is only allowed to be defined once. the `scriptArgs` option did not work either. setting `G_MESSAGES_DEBUG=1` in env doesn't work either.
```

### Additional context

I think this may be related to #344911, as Github-Desktop also depends on `OpenURI` working from within a browser env to invoke github-desktop with the token.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.0.10-zen1, NixOS, 26.05 (Yarara), 26.05.20260531.b51242d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.94.2
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/alexia/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/alexia/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/home/alexia/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/alexia/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/alexia/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf:/nix/store/6jw52bmf68qfpcyxhyh9gb1avir5x7s3-gnome-settings-daemon-50.1/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/hmqgwax4s290mg1mi1g9vbabyjckr0db-lix-2.94.2/share`
 - nixpkgs: `/etc/nix/path/nixpkgs`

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
GitHub: https://github.com/NixOS/nixpkgs/issues/532476
