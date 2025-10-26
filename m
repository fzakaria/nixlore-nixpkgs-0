From: "atimofeev" <atimofeev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/rog-control-center: no tray icon
Date: Sun, 26 Oct 2025 16:55:42 +0000
Message-ID: <455932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/455932
X-GitHub-Login: atimofeev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

25.05

### Describe the bug

When you manually launch rog-control-center via app launcher, tray icon is properly present.
When you instead use `programs.rog-control-center.autoStart`, there is no tray icon present and it won't appear even with manual app launch.

### Steps to reproduce

- Configure Hyprland with Hyprpanel
- Launch it with UWSM
- See Hyprpanel tray icons

### Expected behaviour

Tray icon is present

### Screenshots

_No response_

### Relevant log output

```console
Oct 26 17:38:16 zefir rog-control-center[2891]: [ERROR rog_control_center::notify] zbus signal: receive_notify_gfx_status: org.freedesktop.DBus.Error.ServiceUnknown: The name is not activatable
Oct 26 17:38:16 zefir rog-control-center[2891]: [WARN  rog_control_center::notify] Attempting to start plain dgpu status monitor
Oct 26 17:38:16 zefir systemd[2600]: Starting Virtual filesystem service...
Oct 26 17:38:16 zefir rog-control-center[2891]: [ERROR rog_control_center::tray] Tray unable to be initialised: Watcher(ServiceUnknown("The name is not activatable")). Do you have a system tray enabled?
```

### Additional context

My tray icons work as expected with auto-starting services configured on system level, such as nm-applet or blueman.

```nix
programs.nm-applet.enable = true;
services.blueman.enable = true;
```

### System metadata

❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.0, NixOS, 25.05 (Warbler), 25.05.20251006.20c4598`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - nixpkgs: `/nix/store/d7s7pkgp0shkac0qwf2f9w956fi6rh1i-source`

### Notify maintainers


@K900 
@aacebedo 
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/455932
