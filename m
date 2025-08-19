From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/config/zram: `zramSwap.memoryMax` accepts value max at 50% of memory
Date: Tue, 19 Aug 2025 15:50:08 +0000
Message-ID: <435031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/435031
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

`zramSwap.memoryMax` option allows you to set any value but when it creates zram it ignores your value if it is bigger than half off the physical memory. I know certain amount of zram I want at max and I can't set it exactly with `memoryPercent` but when it is bigger than half of physical ram I am also unable to use `memoryMax` for it :(

### Steps to reproduce

Set `zramSwap.memoryMax` to a 100000000000000000000000 and see that result is only half of your memory

### Expected behaviour

Set value bigger than half of physical ram to `zramSwap.memoryMax` and get exactly what you asked for

### Screenshots

N/A

### Relevant log output

```console
N/A
```

### Additional context

`zramSwap.memoryPercent` allows you to set even 150% percents and the results are correct so the problem is with `zramSwap.memoryMax` though `memoryPercent` has it is own cap which 80GB for my 15GB of physical RAM

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.16.0, NixOS, 25.11 (Xantusia), 25.11.20250814.fbcf476`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `"nixos-25.05"`
 - nixpkgs: `/nix/store/75d0qr8zvhv921ili0y2fqxa5drk9xpi-source`

### Notify maintainers


@NickCao @wizeman @danbst 
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [ ] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [ ] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/435031
