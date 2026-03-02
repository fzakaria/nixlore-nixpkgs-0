From: "nipsy" <nipsy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-rebuild-ng: ignoring and overriding already defined ControlPath
Date: Mon, 02 Mar 2026 18:26:18 +0000
Message-ID: <495907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/495907
X-GitHub-Login: nipsy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

I noticed over the weekend that all of my remote builds instantiated via ```nixos-rebuild``` with the ```--build-host``` option have started failing.  The reason appears to be that despite having an ```~/.ssh/config``` which defines all of this already for my environment, nixos-rebuild is now ignoring some or all of those defined options in lieu of specifying its own broken options, e.g. ControlPath.

```
# cat ~/.ssh/config
Host *
  Compression yes
  ControlMaster auto
  ControlPath /dev/shm/%C

# NIX_SSHOPTS='-F /root/.ssh/config -vvv' nixos-rebuild switch --upgrade --show-trace --flake .#$(hostname -s) --build-host caladan
unpacking 1 channels...
building the system configuration...
debug1: OpenSSH_10.2p1, OpenSSL 3.6.1 27 Jan 2026
debug3: Running on Linux 6.19.5 #1-NixOS SMP PREEMPT_DYNAMIC Fri Feb 27 21:05:57 UTC 2026 x86_64
debug3: Started with: ssh caladan -x -F /root/.ssh/config -vvv -o ControlMaster=auto -o ControlPath=/tmp/nixos-rebuild.tn6v3csk/ssh-%n -o ControlPersist=60 -oPermitLocalCommand=yes "-oLocalCommand=echo started" -- nix-store --serve --write
```

This is broken regardless of whether I try to force the configuration file path option with ```-F /root/.ssh/config```.

As a workaround, I can forcibly override the option with:

```
# NIX_SSHOPTS='-o ControlPath=/dev/shm/%C -vvv' nixos-rebuild switch --upgrade --show-trace --flake .#$(hostname -s) --build-host caladan
unpacking 1 channels...
building the system configuration...
debug1: OpenSSH_10.2p1, OpenSSL 3.6.1 27 Jan 2026
debug3: Running on Linux 6.19.5 #1-NixOS SMP PREEMPT_DYNAMIC Fri Feb 27 21:05:57 UTC 2026 x86_64
debug3: Started with: ssh caladan -x -o ControlPath=/dev/shm/%C -vvv -o ControlMaster=auto -o ControlPath=/tmp/nixos-rebuild.k4iyyb01/ssh-%n -o ControlPersist=60 -oPermitLocalCommand=yes "-oLocalCommand=echo started" -- nix-store --serve --write
```

which thankfully applies my override before its own override allowing everything to work again.

Not sure if this is related at all to #495484 which also is dealing with ControlPath related problems.  But bottom line, nixos-rebuild probably shouldn't be setting this option at all if it's already defined in the configuration in some manner (which admittedly is somewhat tricky to detect probably).

### Steps to reproduce

1. Update nixos-rebuild from a few days ago.
2. ```nixos-rebuild --build-host``` now fails.

### Expected behaviour

The command shouldn't specify its own options breaking already existing or defined options.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

```
# nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.19.5, NixOS, 26.05 (Yarara), 26.05.20260302.cf59864`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/s08d9f5avsqs69r1y2gyivxgfwv4a88c-source`
```

### Notify maintainers

@thiagokokada 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/495907
