From: "mattdale77" <mattdale77@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/gnome-remote-desktop: Cannot enable remote login as gnome-remote-desktop-configuration service does not have pkenv in PATH
Date: Thu, 25 Jun 2026 18:57:31 +0000
Message-ID: <535360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/535360
X-GitHub-Login: mattdale77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

The observed behaviour is that when trying to enable Remote Login (Not Desktop Sharing) it does not enable. The slider moves over but the port is never populated and when leaving and returning from the screen the slider has returned to off

### Steps to reproduce

Enable gnome-remote-desktop
```
   services.gnome.gnome-remote-desktop.enable = true;
   systemd.services.gnome-remote-desktop = { 
     wantedBy = [ "graphical.target" ]; # for starting the unit automatically at boot
   };
   services.displayManager.autoLogin.enable = false;
   networking.firewall.allowedTCPPorts = [ 3389 ];
```

Go to Gnome settings and then System tab. Open Remote Desktop and go to Remote Login tab. Enable the slider, it will not take effect.

Error message can be observed with 
```
journalctl -b | grep -i gnome-remote
```

### Expected behaviour

Remote login should be enabled and port field should be populated.

### Screenshots

_No response_

### Relevant log output

```console
Jun 25 19:02:12 users gnome-control-center[6030]: Failed to enable RDP server: GDBus.Error:org.freedesktop.DBus.Error.Failed: Failed enabling gnome-remote-desktop.service: Failed to execute child process “pkexec” (No such file or directory)
```

### Additional context

There is some discussion of the issue here https://discourse.nixos.org/t/cannot-enable-gnome-remote-desktop-no-pkexec/73327/5

The workaround provided in that thread solves the issue so it should be an easy fix to add the required path to the gnome-remote-desktop-configuration service

### System metadata

nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.35, NixOS, 26.05 (Yarara), 26.05.20260611.a037402`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - nixpkgs: `not found`


### Notify maintainers

@NixOS/gnome 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/535360
