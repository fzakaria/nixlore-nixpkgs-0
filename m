From: "Kharacternyk" <Kharacternyk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/tasks/filesystems: NixOS fails to boot from a root partition with `fsType = "auto"`
Date: Fri, 01 May 2026 16:45:09 +0000
Message-ID: <515538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/515538
X-GitHub-Login: Kharacternyk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

After updating yesterday to the latest `nixos-unstable` (the update fast-forwarded 2-3 weeks), the system refuses to boot (it doesn't meet `basic.target` and tries to drop me into an emergency shell) into the new configuration unless I change `fsType` of the root partition from `"auto"` to `"ext4"`. After changing `fsType` and rerunning `nixos-rebuild boot`, some derivations are rebuilt (notably, `linux-7.0.1-modules`), and the system becomes bootable.

### Steps to reproduce

I don't know whether this can be reliably reproduced on other machines. I'm filling the bug mostly to tell other potential victims about the `fsType` workaround because I've found it accidentally. Basically, I had
```nix
fileSystems."/" = {
  fsType = "auto";
  label = "nixos";
};
```
and I had to change it to
```nix
fileSystems."/" = {
  fsType = "ext4";
  label = "nixos";
};
```
(I used to omit `fsType` completely but one of the previous updates broke that.)
I use GRUB.
Here is the exact commit from my configuration: https://github.com/Kharacternyk/nixos/commit/c04b7c372594150742e7c6a0a1429b3006493636

### Expected behaviour

The system should either refuse to instantiate a config where `fsType = "auto"` for the root partition or, preferrably, boot successfully.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

```
 - system: `"x86_64-linux"`
 - host os: `Linux 7.0.1, NixOS, 26.05 (Yarara), 26.05.20260427.1c3fe55`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.6`
 - nixpkgs: `/nix/store/l61vfkyy0qrnz9bmgx84fa7z3bjzhyp4-source`
```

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
GitHub: https://github.com/NixOS/nixpkgs/issues/515538
