From: "gradientvera" <gradientvera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/crowdsec: old notification config files aren't removed
Date: Mon, 03 Nov 2025 19:15:16 +0000
Message-ID: <458206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/458206
X-GitHub-Login: gradientvera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

Modifying the entries in `services.crowdsec.localConfig.notifications` does not remove the old configuration files from `/etc/crowdsec/notifications/`

### Steps to reproduce

1. Add an entry to `services.crowdsec.localConfig.notifications`
2. Rebuild your system
3. See that a new file has been added to `/etc/crowdsec/notifications/`
4. Modify the entry
5. See that yet another file has been added to `/etc/crowdsec/notifications/`, but the old file was not deleted.
6. Crowdsec loads both the new and the old config

### Expected behaviour

Old notification config entries should be cleaned up.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

As it stands, the notification config files take this form:
```
> sudo ls /etc/crowdsec/notifications/
0mkgah2iyb641yigyw46h78yynm26c4m-notification.yaml
3pmlm2z2rkq0yxjcdjkrx0nvl039vrzq-notification.yaml
```
A fix for this could be to use the notification entry name for the filename rather than the hash, since those *should* be unique already as far as I'm aware.
```
> sudo ls /etc/crowdsec/notifications/
my-notification.yaml
my-other-notification.yaml
```
However the issue of removing entries still stands, so perhaps the solution could be a derivation that contains symlinks to all existing notification entries, then change the notification directory in the config to that? I haven't quite thought this through-

Also, I haven't checked if this is an issue for the other `localConfig` options. Perhaps it is, I haven't checked yet.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.6-zen1, NixOS, 25.11 (Xantusia), 25.11pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.94.0-pre20251101-dev_85db5e3
System type: x86_64-linux
Additional system types: aarch64-linux, armv7l-linux, i686-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /etc/nix/substituter-switcher.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/iqkllfqcfilmaylmwnkbngmvpdwsilcp-lix-2.94.0-pre20251101-dev_85db5e3/share`
 - nixpkgs: `/etc/nix/inputs/nixpkgs`



### Notify maintainers

@M0ustach3 
@TornaxO7 
@06kellyjac 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/458206
