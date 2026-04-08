From: "Borgvall" <Borgvall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/services.displaymanager.gdm: since a few days GDM uses the fourth layer of the de, neo keyboard layout
Date: Wed, 08 Apr 2026 14:39:05 +0000
Message-ID: <507961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/507961
X-GitHub-Login: Borgvall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

Since a few days the GDM uses the fourth layer of the de, neo keyboard layout. This makes it difficult to enter the password.

As a workaround one can switch to TTY2 (ctrl+alt+f2) and login there or press both mod4 keys inside GDM to return to normal input.

### Steps to reproduce

On NixOS unstable:

```nix
  services.displayManager.gdm = {
    enable = true;
    wayland = true;
  };
  services.desktopManager.gnome.enable = true;
  

  services.xserver.xkb = {
    layout = "de,de";
    variant = "neo,nodeadkeys";
    options = "grp:sclk_toggle";
  };
```
`nixous-rebuild`, reboot

### Expected behaviour

GDM should use the normal (neo layer 1) by default.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

My full config can be found on Github https://github.com/Borgvall/nixos.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.19.11, NixOS, 26.05 (Yarara), 26.05.20260405.68d8aa3`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3+1`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/gay80fqbpm2wakbsyd4in44gx0cwx3h5-source`

### Notify maintainers

@bobby285271 @dasj19 @hedning @jtojnar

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
GitHub: https://github.com/NixOS/nixpkgs/issues/507961
