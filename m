From: "tzok" <tzok@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: keepassxc: ssh-agent integration stopped working
Date: Tue, 02 Dec 2025 12:08:56 +0000
Message-ID: <467096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/467096
X-GitHub-Login: tzok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

I am experiencing a regression regarding the integration of KeePassXC and the SSH agent in NixOS.

I have the `ssh-agent` service enabled, and KeePassXC is configured to integrate with it. KeePassXC is auto-started via the `home-manager` configuration path: `xsession.windowManager.i3.config.startup`.

The setup previously worked correctly. Upon unlocking the KeePassXC database, the SSH keys were automatically imported by the running SSH agent.

This functionality no longer works under the `25.11` stable channel.

*   **Working Revision:** `nixos-unstable` rev `08dacfca559e1d7da38f3cf05f1f45ee9bfd213c` (October 28).
*   **Non-Working Revision (Current):** `nixos-25.11` rev `8bb5646e0bed5dbd3ab08c7a7cc15b75ab4e1d0f` (November 30).

I confirmed that the SSH agent service is functioning correctly. If I close the auto-started instance of KeePassXC and then launch it manually from a terminal session, it detects the agent and imports the keys as expected.

This indicates the issue relates specifically to initialization or environment variable propagation when KeePassXC is launched via `home-manager`'s startup mechanism. Potential component suspects include `systemd`, `i3`, `ssh-agent`, or `keepassxc`.


### Steps to reproduce

Relevant parts of my flake.nix:
```nix
  inputs = {
    # stable
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-25.11";

    # home-manager
    home-manager = {
      url = "github:nix-community/home-manager/release-25.11";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  }
```

Relevant parts of my home-mananger config:
```nix
  programs = {
    keepassxc = {
      enable = true;
      settings = {
        SSHAgent.Enabled = true;
      };
    };
  }

  services = {
    ssh-agent.enable = true;
  }

  xsession = {
    enable = true;
    windowManager.i3 = {
      enable = true;
      config = {
        startup = [
          { command = "${pkgs.keepassxc}/bin/keepassxc"; }
        ];
      };
    };
  };
```

### Expected behaviour

Log into NixOS; i3 starts; KeepassXC unlock window appears; unlock database; open terminal; type `ssh-add -l`; see your SSH keys

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

- system: `"x86_64-linux"`
 - host os: `Linux 6.17.8-zen1, NixOS, 25.11 (Xantusia), 25.11.20251130.8bb5646`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"home-manager-24.11.tar.gz, nixos-24.11"`
 - nixpkgs: `/nix/store/dgp9wmspgm6zhl66f0c81rvg3v7wwbsb-source`

### Notify maintainers

@SigmaSquadron @ryand56 @d-brasher 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/467096
