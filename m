From: "shymega" <shymega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: zfs: tries to write to `/usr/share/bash-completions` from within the sandbox
Date: Sun, 03 May 2026 20:54:19 +0000
Message-ID: <516227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/516227
X-GitHub-Login: shymega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

In both NixOS stable (25.11) and unstable, when building ZFS, the default bash completion leaks outside of the sandbox.

I have been patching this in my NixOS config for a while, but I believe it needs fixing in Nixpkgs.

It seems to be isolated to the `zfs-build.m4` configuration script in ZFS upstream, and can be reproduced on Determinate Nix and upstream Nix.


### Steps to reproduce

Specifically, it is the `zfs-user` package, and can be reproduced by running `nix build` on `config.zfs.package` without my patch, which is in a PR here: https://github.com/NixOS/nixpkgs/pull/516228

### Expected behaviour

The expected behavior is for the package to build with no errors.

### Screenshots

_No response_

### Relevant log output

```console
zfs-user> checking default bash completion directory... /usr/share/bash-completion/completions
zfs-user>  /nix/store/vzx1mi9c0xfadmsm9dhd83d005cb1qs9-coreutils-9.8/bin/mkdir -p '/usr/share/bash-completion/completions'
```

### Additional context

The full build log is attached to this issue, but the specific log entry is in the code block.

[zfs-25.11-bashcompletiondir.log](https://github.com/user-attachments/files/27324547/zfs-25.11-bashcompletiondir.log)



### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.0.1-cachyos, NixOS, 25.11 (Xantusia), 25.11.20260501.26ef669`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Determinate Nix 3.19.0) 2.34.6`
 - channels(root): `"nixos-25.11"`
 - nixpkgs: `/nix/store/pq5i4y66xhcpcb0xylryk5j501zmhyq0-nixos-25.11/nixos`



### Notify maintainers

@adamcstephens @amarshal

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
GitHub: https://github.com/NixOS/nixpkgs/issues/516227
