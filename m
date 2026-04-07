From: "landure" <landure@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/networking.dhcpcd: `systemctl reload dhcpcd` fails due to missing configuration file
Date: Tue, 07 Apr 2026 19:55:56 +0000
Message-ID: <507706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/507706
X-GitHub-Login: landure
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

When running:

```bash
sudo systemctl reload dhcpcd.service
```

The command output no error, but the DHCP lease isn't renewed.
This error appears in the logs:

```text
# journalctl --unit dhcpcd.service --pager-end
read_config: /etc/dhcpcd.conf: No such file or directory
```

The issue stems from the `ExecReload` command of the service:

```nix
          ExecStart = "@${dhcpcd}/sbin/dhcpcd dhcpcd --quiet ${lib.optionalString cfg.persistent "--persistent"} --config ${dhcpcdConf}";
          ExecReload = "${dhcpcd}/sbin/dhcpcd --rebind";
```

It should at least be:

```nix
          ExecReload = "${dhcpcd}/sbin/dhcpcd --rebind --config ${dhcpcdConf}";
```

In addition to this minimal fix, it would be nice to add an option to allow installing `${dhcpcdConf}` file at `/etc/dhcpcd.conf` to allow for consistent behavior when using `sudo dhcpcd --rebind`.
I believe this option should be enabled by default.

### Steps to reproduce

Enable `networking.dhcpcd` on a system without NetworkManager enabled. (I use it with `networking.wireless.iwd`.

### Expected behaviour

`systemctl reload dhcpcd.service` renew the DHCP lease without error.

### Screenshots

_No response_

### Relevant log output

```console
read_config: /etc/dhcpcd.conf: No such file or directory
```

### Additional context

This issue impacts dhcp lease renewal when exiting sleep.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.0-51-generic, Ubuntu, 24.04.4 LTS (Noble Numbat), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/nhaqhkzw9vipmzmml76z1kmscvq8nb86-nixpkgs/nixpkgs`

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
GitHub: https://github.com/NixOS/nixpkgs/issues/507706
