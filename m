From: "Dan-Theriault" <Dan-Theriault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/borgmatic: Missing support for ZFS hooks
Date: Fri, 01 Aug 2025 22:14:00 +0000
Message-ID: <430233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/430233
X-GitHub-Login: Dan-Theriault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

Borgmatic includes support for [filesystem snapshots](https://torsion.org/borgmatic/docs/how-to/snapshot-your-filesystems/) with ZFS, BRTFS, and LVM. I have enabled the zfs support in my configuration:

```nix
services.borgmatic = {
  enable = true;
  settings.zfs = {};
  ...
}
```

Running `sudo borgmatic` manually works as expected (snapshots are created, backed up, and deleted). However, the borgmatic systemd unit fails.

There are some fairly obvious (mostly from upstream documentation) changes to make:

```nix
systemd.services.borgmatic = {
  path = [ config.boot.zfs.package ];
  serviceConfig = {
    NoNewPrivileges = false;
    PrivateDevices = false;
    CapabilityBoundingSet = lib.mkForce null;
    # this next line is included in latest upstream unit, should become unnecessary
    SystemCallFilter= "@system-service @mount";
  };
};
```

However I'm still seeing unit failures & a bit stuck:

```
Aug 01 17:34:52 merrimack systemd[1]: Starting borgmatic backup...
Aug 01 17:35:53 merrimack borgmatic[2298933]: INFO myrepo: Creating archive
Aug 01 17:35:53 merrimack borgmatic[2298933]: CRITICAL myrepo: Error running actions for repository
Aug 01 17:35:53 merrimack borgmatic[2298933]: CRITICAL myrepo: Command 'zfs destroy rpool/new/home@borgmatic-2296350' returned no>
Aug 01 17:35:53 merrimack borgmatic[2298933]: CRITICAL /etc/borgmatic/config.yaml: Error running configuration
Aug 01 17:35:53 merrimack borgmatic[2298933]: CRITICAL /etc/borgmatic/config.yaml: An error occurred
Aug 01 17:35:53 merrimack borgmatic[2298933]: CRITICAL
Aug 01 17:35:53 merrimack borgmatic[2298933]: CRITICAL summary:
Aug 01 17:35:53 merrimack borgmatic[2298933]: CRITICAL An error occurred
Aug 01 17:35:53 merrimack borgmatic[2298933]: CRITICAL Error running actions for repository
Aug 01 17:35:53 merrimack borgmatic[2298933]: CRITICAL cannot destroy snapshots: permission denied
Aug 01 17:35:53 merrimack borgmatic[2298933]: CRITICAL Command 'zfs destroy rpool/new/home@borgmatic-2296350' returned non-zero exit>
Aug 01 17:35:53 merrimack borgmatic[2298933]: CRITICAL Error running configuration
Aug 01 17:35:53 merrimack borgmatic[2298933]: CRITICAL
Aug 01 17:35:53 merrimack borgmatic[2298933]: CRITICAL Need some help? https://torsion.org/borgmatic/#issues
Aug 01 17:35:53 merrimack systemd-inhibit[2298930]: /nix/store/90xn4v6a1fqjgfam5k8x5xym4ph890wq-borgmatic-2.0.6/bin/borgmatic failed>
Aug 01 17:35:53 merrimack systemd[1]: borgmatic.service: Main process exited, code=exited, status=1/FAILURE
Aug 01 17:35:53 merrimack systemd[1]: borgmatic.service: Failed with result 'exit-code'.
Aug 01 17:35:53 merrimack systemd[1]: Failed to start borgmatic backup.
```



### Steps to reproduce

Add `settings.zfs = {}` to an existing borgmatic configuration and label one or more ZFS datasets for backup (with ZFS property `org.torsion.borgmatic:backup`).

### Expected behaviour

Borgmatic systemd service behavior matches manual invocation of borgmatic for zfs hooks.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.35, NixOS, 25.11 (Xantusia), 25.11pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - nixpkgs: `/nix/store/cd7fkv2r1nflz758r8bsnqfvkq7f72wj-source`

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
GitHub: https://github.com/NixOS/nixpkgs/issues/430233
