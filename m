From: "zackw" <zackw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/modules/tasks/auto-upgrade.nix: inadequate shell quoting for --flake argument
Date: Mon, 06 Oct 2025 18:07:07 +0000
Message-ID: <449213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/449213
X-GitHub-Login: zackw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

Flake URLs can contain shell special characters.  The module doesn't try to quote these at all, so for instance

```nix
  system.autoUpgrade = {
    enable = true;
    allowReboot = true;
    flake = "git+https://git.sr.ht/~zackw/server-configs?ref=nix-and-guix&dir=nix#tinka";
  };
```

will produce a `nixos-upgrade-start` script containing this:

```sh
/nix/store/5h1qdgvsalvhffd5yqsg0bfqi7dkk82w-nixos-rebuild/bin/nixos-rebuild boot --refresh --flake git+https://git.sr.ht/~zackw/server-configs?ref=nix-and-guix&dir=nix#tinka --upgrade
```

The shell will interpret the unquoted `&` as a _command separator_; it will try to run `/nix/store/5h1qdgvsalvhffd5yqsg0bfqi7dkk82w-nixos-rebuild/bin/nixos-rebuild boot --refresh --flake git+https://git.sr.ht/~zackw/server-configs?ref=nix-and-guix` and `dir=nix#tinka --upgrade`, concurrently. Neither of these is what I wanted to happen.

In the same URL, `+`, `~`, `?`, and `#` are also potentially troublesome.

### Steps to reproduce

1. Have a `system.autoUpgrade` configuration that references a flake URL containing an `&`.
2. Manually invoke the upgrade service (`systemctl start nixos-upgrade.service`)
3. Observe that the URL is misinterpreted due to the unquoted `&`.

### Expected behaviour

The value of `system.autoUpgrade.flake` should be properly quoted when emitted into a shell script.

### Screenshots

_No response_

### Relevant log output

```console
# PAGER=cat journalctl -u nixos-upgrade.service
Oct 06 03:10:07 tinka systemd[1]: Starting NixOS Upgrade...
Oct 06 03:10:07 tinka nixos-upgrade-start[45935]: /nix/store/1wkc5x5c08gfcw1vcz8dcr9spikg0zs3-unit-script-nixos-upgrade-start/bin/nixos-upgrade-start: line 4: --upgrade: command not found
Oct 06 03:10:07 tinka systemd[1]: nixos-upgrade.service: Main process exited, code=exited, status=127/n/a
Oct 06 03:10:07 tinka systemd[1]: nixos-upgrade.service: Failed with result 'exit-code'.
Oct 06 03:10:07 tinka systemd[1]: Failed to start NixOS Upgrade.
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.49, NixOS, 25.05 (Warbler), 25.05.20250929.5ed4e25`
 - multi-user?: `no`
 - sandbox: `yes`
 - version:
   ```
   nix-env (Lix, like Nix) 2.91.3
   System type: x86_64-linux
   Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux
   Features: gc, signed-caches
   System configuration file: /etc/nix/nix.conf
   User configuration files: /root/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/root/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/root/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/root/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
   Store directory: /nix/store
   State directory: /nix/var/nix
   Data directory: /nix/store/x3wvfpzc8n9myx6ahjdrpn5kq9irm55m-lix-2.91.3/share
   ```
 - nixpkgs: `not found`

### Notify maintainers

@iFreilicht 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/449213
