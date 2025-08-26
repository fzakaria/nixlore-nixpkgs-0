From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/weblate: local ssh wrapper points to store path of ssh binary
Date: Tue, 26 Aug 2025 09:39:42 +0000
Message-ID: <437065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437065
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

Weblate appears to generate a local wrapper script for calling `ssh` (e.g., for git operations) and `scp`. This script is (for me) located at `/var/lib/weblate/ssh/bin-df2b168dfff1f26f/ssh` (and `scp`, respectively) and looks like this:

```
#!/bin/sh
exec /nix/store/i0nlz4mcyxzxd96x5dv0zcy23z6xkvzy-openssh-10.0p2/bin/ssh \
    -o "UserKnownHostsFile=/var/lib/weblate/ssh/known_hosts" \
    -o "IdentityFile=/var/lib/weblate/ssh/id_rsa" \
    -o "IdentityFile=/var/lib/weblate/ssh/id_ed25519" \
    -o StrictHostKeyChecking=yes \
    -o HashKnownHosts=no \
    -o UpdateHostKeys=yes \
    -F /var/lib/weblate/ssh/config \
     \
    "$@"
```

This works as long as the store path exists, but after updating my system it eventually was garbage collected.

### Steps to reproduce

1. Enable the `services.weblate` module and run it for a few months
2. Update your system and enable Nix garbage collection
3. Git push/pull operations in Weblate break because the SSH binary disappeared

### Expected behaviour

The wrapper script should either be generated in the nix store by the module so it's respected by the garbace collector, or point to a more stable path like `/etc/profiles/per-user/weblate/bin/ssh`

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.40, NixOS, 25.05 (Warbler), 25.05pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - nixpkgs: `/nix/store/x2k3b38vdbrpxsf262lpwlmpf8nggbxj-source`

### Notify maintainers

@erictapen 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/437065
