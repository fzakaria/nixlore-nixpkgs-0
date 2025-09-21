From: "zackw" <zackw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/modules/services/networking/ntp/chrony.nix: omit keyfile directive from generated config by default, add keyfile option
Date: Sun, 21 Sep 2025 19:28:55 +0000
Message-ID: <445035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/445035
X-GitHub-Login: zackw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

The chrony service module unconditionally writes a config file for chronyd containing the line

```
keyfile /var/lib/chrony/chrony.keys
```

It ensures that the file `/var/lib/chrony/chrony.keys` exists (using systemd-tmpfiles rules) but it does not offer any way to set the _contents_ of this file.  Also, it gets the access control bits on the file wrong.

chrony's keyfile is supposed to contain shared secret keys for NTP peer authentication. The file is meant to be created by the sysadmin, it is not supposed to be owned by the chrony user, and it's supposed to be read-only for the chrony user.  There's no point having a `keyfile` directive in chrony.conf at all if you're not actually using NTP peer authentication.

The chrony module should add an option allowing the system builder to specify the path to a key file, which could then be provisioned as a system secret, using sops-nix or similar; this option should default to null, meaning to omit any `keyfile` directive from chrony.conf.  The module should not cause the file to be created, even if a path is specified.

### Steps to reproduce

1. Build a test NixOS configuration containing these options:
    ```nix
    services.chrony.enable = true;
    services.timesyncd.enable = false;
    ```
2. Boot the test VM and log in as root.
3. `journalctl -u chronyd.service -p warning` should print, among other things, a line like this:
    ```none
    Sep 21 18:26:33 test-vm chronyd[558]: Having write access to /var/lib/chrony/chrony.keys
    ````
4. `ls -l /var/lib/chrony` should print something like
    ```none
    total 1
    -rw-r----- 1 chrony chrony 42 Sep 21 19:11 chrony.drift
    -rw-r----- 1 chrony chrony  0 Sep 21 18:26 chrony.keys
    -rw-r----- 1 chrony chrony  0 Sep 21 18:26 chrony.rtc
    ```

### Expected behaviour

With no further configuration, in step 3 the "having write access" warning should not appear, and in step 4 there should be no chrony.keys file.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.48, NixOS, 25.05 (Warbler), 25.05.20250920.b2a3852`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.91.3
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /nix/scratch/root/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/nix/scratch/root/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/nix/scratch/root/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/root/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/x3wvfpzc8n9myx6ahjdrpn5kq9irm55m-lix-2.91.3/share`
 - nixpkgs: `not found`

### Notify maintainers

@thoughtpolice @vifino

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
GitHub: https://github.com/NixOS/nixpkgs/issues/445035
