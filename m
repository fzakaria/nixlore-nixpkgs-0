From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: lldpd
Date: Mon, 23 Nov 2026 14:48:33 +0000
Message-ID: <592148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/592148
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

- build *lldpd* on *aarch64-linux*

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/352617187

### Relevant log output

```console
In file included from /nix/store/g7kbla20y6grmjywc7v4d19x50hayn1m-glibc-2.44-57-dev/include/bits/sigcontext.h:30,
                 from /nix/store/g7kbla20y6grmjywc7v4d19x50hayn1m-glibc-2.44-57-dev/include/signal.h:301,
                 from /nix/store/g7kbla20y6grmjywc7v4d19x50hayn1m-glibc-2.44-57-dev/include/sys/param.h:28,
                 from client.c:21:
/nix/store/g7kbla20y6grmjywc7v4d19x50hayn1m-glibc-2.44-57-dev/include/asm/sigcontext.h:81:9: error: unknown type name '__u128'; did you mean '__u32'?
   81 |         __u128 vregs[32];
      |         ^~~~~~
      |         __u32
compilation terminated due to -Wfatal-errors.
```

### Additional context

I assumed #581990 was going to fix this, but it turns out the channel already has that PR and the build is still broken.

### System metadata

 - system: `"aarch64-linux"`
 - host os: `Linux 6.18.63, NixOS, 26.05 (Yarara), 26.05`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.97.0-dev-4da55a9
System type: aarch64-linux
Additional system types:
Features: signed-caches, gc
System configuration file: /etc/nix/nix.conf
User configuration files: /home/benaryorg/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/benaryorg/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/benaryorg/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/benaryorg/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/h1xvwzdwyjyyxw5dzdk3jsrgj4ahkj70-lix-2.97.0-dev-4da55a9/share`
 - nixpkgs: `/nix/store/ykp1jp4k8x1zlfzmh339nz6gzj9rd4rs-source`

### Notify maintainers

@fpletz

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/592148
