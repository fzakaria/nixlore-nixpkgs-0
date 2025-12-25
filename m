From: "Mershl" <Mershl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nautilus: "Run as a Program" silently fails when using ptyxis as GNOME terminal
Date: Thu, 25 Dec 2025 13:50:48 +0000
Message-ID: <474115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/474115
X-GitHub-Login: Mershl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

Nautilus offers the context menu option `Run as a Program` for executable sh files. When using ptyxis instead of gnome-console this option silently fails in the GUI with a log entry `org.gnome.Nautilus: Could not start app: Unable to find terminal required for application`.

upstream bug tracker shows no open issues for nautilus+ptyxis: https://gitlab.gnome.org/GNOME/nautilus/-/issues?state=all&search=ptyxis

workaround:
using `programs.nautilus-open-any-terminal.enable` adds an additional `Execute in ptyxis` beneath `Run as a Program` option to nautilus context menu which works. context menu looks weird with both entries, but it works.

### Steps to reproduce

1) configuration.nix
```
  services.displayManager.gdm.enable = true;
  services.desktopManager.gnome.enable = true;

  environment.gnome.excludePackages = with pkgs; [
    gnome-console
  ];

  environment.systemPackages = with pkgs; [
    ptyxis
  ];
```

2) create a sh file with the executable flag set
3) right click the sh file in Nautilus, select the context option `Run as a Program`

### Expected behaviour

sh file is executed in ptyxis started from the context menu of nautilus

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.2, NixOS, 25.11 (Xantusia), 25.11.2403.76701a179d3a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixos-25.11"`
 - nixpkgs: `/nix/store/1lvfcfvk3mz6pmrh63ljhfz7v9hw1aca-nixos-25.11/nixos`
```

### Notify maintainers

@bobby285271 @dasj19 @hedning @jtojnar

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/474115
