From: "Rua" <Rua@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/auto-upgrade: Flake URL appears to be getting mangled
Date: Tue, 18 Nov 2025 18:28:40 +0000
Message-ID: <462962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/462962
X-GitHub-Login: Rua
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

The auto-upgrade failed because it cannot find the flake directory. However, in the error message, the flake URL it seems to be searching for is not the URL I gave it.

### Steps to reproduce

Using the following config:
```nix
  system.autoUpgrade = {
    enable = true;
    operation = "boot";
    flake = "git+ssh://git@my_ipv6/nixos-flake";
    dates = "04:40";
  };
```

Then run
```
sudo systemctl start nixos-upgrade.service
```

### Expected behaviour

The update service should complete successfully.

### Screenshots

_No response_

### Relevant log output

```console
Nov 18 19:14:47 xenia systemd[1]: Starting NixOS Upgrade...
Nov 18 19:14:47 xenia nixos-upgrade-start[11367]: error: getting status of '/git+ssh:/git@my_ipv6/nixos-flake': No such file or directory
Nov 18 19:14:47 xenia nixos-upgrade-start[11366]: Command 'nix --extra-experimental-features 'nix-command flakes' build --print-out-paths 'git+ssh://git@my_ipv6/nixos-flake#nixosConfigurations."xenia".config.system.build.nixos-rebuild' --refresh --no-link' returned non-zero exit status 1.
Nov 18 19:14:47 xenia systemd[1]: nixos-upgrade.service: Main process exited, code=exited, status=1/FAILURE
Nov 18 19:14:47 xenia systemd[1]: nixos-upgrade.service: Failed with result 'exit-code'.
Nov 18 19:14:47 xenia systemd[1]: Failed to start NixOS Upgrade.
Nov 18 19:14:47 xenia systemd[1]: nixos-upgrade.service: Consumed 98ms CPU time, 22.1M memory peak, 2.2M read from disk, 152B incoming IP traffic, 224B outgoing IP traffic.
```

### Additional context

In my config, the flake URL I specified was `git+ssh://git@my_ipv6/nixos-flake`, but in the error message being shown, it is failing to find `/git+ssh:/git@my_ipv6/nixos-flake`. One of the slashes in the URL has "migrated" to beginning.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.58, NixOS, 25.11 (Xantusia), 25.11.20251116.50a96ed`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/qjg5hnnkydk3mri5k6rydhj08x9s7xya-source`

### Notify maintainers

_No response_

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/462962
