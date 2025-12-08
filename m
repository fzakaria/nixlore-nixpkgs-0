From: "aserowy" <aserowy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/system-autoupgrade: Upgrades to old flake configuration if github api is not reachable
Date: Mon, 08 Dec 2025 05:26:17 +0000
Message-ID: <468878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/468878
X-GitHub-Login: aserowy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

With the following configuration, the update process started and finished successfully.

```nix
  system = {
    autoUpgrade = {
      enable = true;
      allowReboot = false;
      flake = "github:aserowy/dots";
      # NOTE: no recreate-lock-file because updates are automated with gh actions
      flags = [
        "-L"
      ];
      dates = "weekly";
      randomizedDelaySec = "30min";
      fixedRandomDelay = true;
    };
  };
```

Programs installed a week ago were not installed anymore. Thus i checked the upgrade logs and found:

```log
Dec 08 05:22:11 workstation nixos-upgrade-start[4171301]: building the system configuration...
Dec 08 05:22:12 workstation nixos-upgrade-start[4172264]: warning: error: unable to download 'https://api.github.com/repos/aserowy/dots/commits/HEAD': Could not re>
Dec 08 05:22:12 workstation nixos-upgrade-start[4172264]: warning: error: unable to download 'https://api.github.com/repos/aserowy/dots/commits/HEAD': Could not re>
Dec 08 05:22:13 workstation nixos-upgrade-start[4172264]: warning: error: unable to download 'https://api.github.com/repos/aserowy/dots/commits/HEAD': Could not re>
Dec 08 05:22:14 workstation nixos-upgrade-start[4172264]: warning: error: unable to download 'https://api.github.com/repos/aserowy/dots/commits/HEAD': Could not re>
Dec 08 05:22:17 workstation nixos-upgrade-start[4172264]: warning: error: unable to download 'https://api.github.com/repos/aserowy/dots/commits/HEAD': Could not re>
Dec 08 05:23:57 workstation nixos-upgrade-start[4171301]: Done. The new configuration is /nix/store/yqh0ld09iv8llp69ri4ica53y14d8k0n-nixos-system-workstation-25.11>
Dec 08 05:23:57 workstation systemd[1]: nixos-upgrade.service: Deactivated successfully.
Dec 08 05:23:57 workstation systemd[1]: Finished NixOS Upgrade.
Dec 08 05:23:57 workstation systemd[1]: nixos-upgrade.service: Consumed 1.295s CPU time, 194.2M memory peak, 146.4M read from disk, 128K written to disk.
```

### Steps to reproduce

i am unsure how to reproduce the behavior of an external service like github api.

### Expected behaviour

The update should fail if the target could not be reached.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.59, NixOS, 26.05 (Yarara), 26.05.20251202.418468a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/xsdf4r7hl94n1a1kjj02ibs611jnmadn-source`

(this information was retrieved after i reupdated with my current flake)

### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/468878
