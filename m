From: "hakan-demirli" <hakan-demirli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/slurm: different PlugStackConfig on different architectures
Date: Wed, 01 Oct 2025 10:16:20 +0000
Message-ID: <447698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/447698
X-GitHub-Login: hakan-demirli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

**All slurm nodes and the server must have identical config files. This includes the **paths** of the included configurations.**

--------------
slurm.conf contains different PlugStackConfig on different architectures:
**x86**
```
PlugStackConfig=/nix/store/mn54xr1g1gvl197bqsbqmx0s6rpzmwfq-plugstack.conf/plugstack.conf
```
**aarch64**
```
PlugStackConfig=/nix/store/k586va20bnkpwc9nyn896d4kjn260f4g-plugstack.conf/plugstack.conf
```

https://github.com/NixOS/nixpkgs/blob/5ed4e25ab58fd4c028b59d5611e14ea64de51d23/nixos/modules/services/computing/slurm/slurm.nix#L29-L32

### Steps to reproduce

Evaluate the slurm nix config on different architectures with different configurations.

### Expected behaviour

Identical store paths for PlugStackConfig file.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

File contents are identical. Empty.

But, the paths are different.

### System metadata

x86
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.16.8, NixOS, 25.11 (Xantusia), 25.11.20250921.554be64`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - nixpkgs: `/nix/store/yw0wijix50n0y2ii15sk8kvnwgalpq6f-source`
```

aarch64
```
 - system: `"aarch64-linux"`
 - host os: `Linux 6.12.41, NixOS, 25.11 (Xantusia), 25.11.20250921.554be64`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - nixpkgs: `/nix/store/yw0wijix50n0y2ii15sk8kvnwgalpq6f-source`
```



### Notify maintainers

@markuskowa 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/447698
