From: "theneosloth" <theneosloth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: biboumi: Service fails with "Failed to open database file"
Date: Mon, 23 Feb 2026 20:56:51 +0000
Message-ID: <493443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/493443
X-GitHub-Login: theneosloth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

I'm trying to deploy biboumi to my nixos server and the service fails to start

### Steps to reproduce

1. Attempt to start the biboumi service using the following configuratin

```
  services.biboumi = {
    enable = true;
    settings.hostname = "biboumi.${domainName}";
    settings.password="xxxxx";
  };
```
2. Service fails to start due to permission issues


### Expected behaviour

I expect the default config to successfully create all the necessary files

### Screenshots

_No response_

### Relevant log output

```console
Feb 23 20:22:51 nixos systemd[1]: biboumi.service: Scheduled restart job, restart counter is at 2.
Feb 23 20:22:51 nixos systemd[1]: Starting Biboumi, XMPP to IRC gateway...
Feb 23 20:22:51 nixos vh401azlf5i72g5sp2v9i3n4dk81dljk-biboumi-prestart[65172]: + cat /nix/store/asx0575ws95fzvaz0hlz2rdyx8n1sg8s-biboumi.cfg /dev/null
Feb 23 20:22:51 nixos vh401azlf5i72g5sp2v9i3n4dk81dljk-biboumi-prestart[65173]: + install -m 644 /dev/stdin /run/biboumi/biboumi.cfg
Feb 23 20:22:51 nixos biboumi[65175]: Using configuration file: /run/biboumi/biboumi.cfg
Feb 23 20:22:51 nixos biboumi[65175]: Opening database: /var/lib/biboumi/biboumi.sqlite
Feb 23 20:22:51 nixos biboumi[65175]: Failed to open database file /var/lib/biboumi/biboumi.sqlite: unable to open database file
Feb 23 20:22:51 nixos biboumi[65175]: 
Feb 23 20:22:51 nixos systemd[1]: biboumi.service: Main process exited, code=exited, status=1/FAILURE
Feb 23 20:22:51 nixos systemd[1]: biboumi.service: Failed with result 'exit-code'.
Feb 23 20:22:51 nixos systemd[1]: Failed to start Biboumi, XMPP to IRC gateway.
Feb 23 20:22:51 nixos systemd[1]: biboumi.service: Scheduled restart job, restart counter is at 3.
```

### Additional context

The directories created by the service under /var/lib. They contain no files after trying to start the service
```
drwxr-xr-x 12 root    root    4096 Feb 23 20:22 .
drwxr-xr-x  9 root    root    4096 Feb 18 22:59 ..
lrwxrwxrwx  1 root    root      15 Feb 23 20:22 biboumi -> private/biboumi
drwx------  3 root    root    4096 Feb 23 20:22 private
```

### System metadata

System running the service
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.10, NixOS, 26.05 (Yarara), 26.05.20260215.ac055f3`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - nixpkgs: `not found`
```
Deployed from my machine using [deploy-rs
](https://github.com/serokell/deploy-rs)

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.12-200.fc43.x86_64, Fedora Linux, 43 (KDE Plasma Desktop Edition), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.94.0
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/neosloth/.config/nix/nix.conf:/home/neosloth/.config/kdedefaults/nix/nix.conf:/etc/xdg/nix/nix.conf:/usr/share/kde-settings/kde-profile/default/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/vr4a39d4bw01793jl4qap839rlvmc143-lix-2.94.0/share`
 - nixpkgs: `/nix/store/ibkqqv0s59z3yalkc3y1gw4aiscwhxkp-source`
```

### Notify maintainers

@woffs

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/493443
