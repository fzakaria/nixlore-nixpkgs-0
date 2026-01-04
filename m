From: "hgl" <hgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-rebuild-ng: failed to start transient service unit - invalid environment block
Date: Sun, 04 Jan 2026 09:08:27 +0000
Message-ID: <476801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/476801
X-GitHub-Login: hgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

I tried to use nixos-rebuild-ng remotely (via --target-host) on debian bullseye with nix installed, during the nixos lustrate installation process.

It eventually failed with
```
Failed to start transient service unit: Invalid environment block.
Command 'ssh -o ControlMaster=auto -o ControlPath=/tmp/nixos-rebuild.yyfk4qst/ssh-%n -o ControlPersist=60 root@host -- env NIXOS_INSTALL_BOOTLOADER=1 systemd-run -E LOCALE_ARCHIVE -E NIXOS_INSTALL_BOOTLOADER --collect --no-ask-password --pipe --quiet --service-type=exec --unit=nixos-rebuild-switch-to-configuration /nix/store/vbpgrxag3k839vmfknmkrrn7winip5i5-nixos-system-s1-26.05.20251227.3edc4a3/bin/switch-to-configuration boot' returned non-zero exit status 1
```

The reason, I believe, is that Debian's systemd is too old `systemd 247 (247.3-7+deb11u6)`, and its systemd-run requires `-E NAME=VALUE` format.

Could nixos-rebuild-ng use syntax like `-E LOCALE_ARCHIVE=$LOCALE_ARCHIVE` to widen the support? Or does adding systemd to `nixos-rebuild-ng`'s runtime dep makes sense?


### Steps to reproduce

run
```
nixos-rebuild boot --target-host root@host
```

### Expected behaviour

Succeed

### Screenshots

_No response_

### Relevant log output

```console
Failed to start transient service unit: Invalid environment block.
Command 'ssh -o ControlMaster=auto -o ControlPath=/tmp/nixos-rebuild.yyfk4qst/ssh-%n -o ControlPersist=60 root@host -- env NIXOS_INSTALL_BOOTLOADER=1 systemd-run -E LOCALE_ARCHIVE -E NIXOS_INSTALL_BOOTLOADER --collect --no-ask-password --pipe --quiet --service-type=exec --unit=nixos-rebuild-switch-to-configuration /nix/store/vbpgrxag3k839vmfknmkrrn7winip5i5-nixos-system-s1-26.05.20251227.3edc4a3/bin/switch-to-configuration boot' returned non-zero exit status 1
```

### Additional context

_No response_

### System metadata

- system: `"x86_64-linux"`
 - host os: `Linux 5.10.0-34-cloud-amd64, Debian GNU/Linux, 11 (bullseye), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.32.4`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/a47in4d39ig0vxdv8p3lsxbllpl1vvny-source`

### Notify maintainers

@thiagokokada 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/476801
