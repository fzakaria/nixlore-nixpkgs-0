From: "steelman" <steelman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/xserver: `xserver.nix` doesn't enable any window manager by default
Date: Wed, 18 Mar 2026 20:00:09 +0000
Message-ID: <501127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/501127
X-GitHub-Login: steelman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

In a minimal default configuration lightdm does not start X11 session. Apparently no window/desktop manager is enabled along with lightdm in `xserver.nix`. When I set `services.xserver.windowManager.awesome.enable` to `true`, rebuilt the system **and** restarted `display-manager.service`, I was finally able to log into an X11 session.

### Steps to reproduce

1. Boot the minimal ISO image to install NixOS
2. run `nixos-generate-config`
3. uncomment `services.xserver.enable = true;`
4. run `nixos-install` and reboot
5. try logging in as a normal user

### Expected behaviour

Lightdm starts an X11 session with some default window/desktop manager.

### Screenshots

_No response_

### Relevant log output

```console
/var/log/lightdm/lightdm.log.old:[+1115.30s] DEBUG: Seat seat0: Failed to find session configuration default
/var/log/lightdm/lightdm.log.old:[+1115.30s] DEBUG: Seat seat0: Can't find session 'default'


lightdm tries to open `/nix/store/i9qxi7827jwbs3793p4i39nrmv44lylb-desktops/share/xsessions/default.desktop` but fails because the directory is empty.
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.76, NixOS, 25.11 (Xantusia), 25.11.7702.48652e9d5aea`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/dkhiwsn2mxi293907klnpzdwa6m2xb0i-nixos-25.11.7702.48652e9d5aea/nixos`


### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/501127
