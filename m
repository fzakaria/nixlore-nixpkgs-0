From: "nbdd0121" <nbdd0121@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/envfs: enabling envfs causes systemd boot failure if impermanence is also enabled
Date: Mon, 17 Nov 2025 11:59:35 +0000
Message-ID: <462556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/462556
X-GitHub-Login: nbdd0121
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

The envfs module disables creation of /bin/sh and /usr/bin/env. If impermanence is enabled, it will prevent the system from booting as systemd will refuse to boot if /usr is not present (or empty).

It only works without impermanence because the user has likely at least run the activation script that creates /bin/sh and /usr/bin/env once, so during early booting (before envfs is mounted), the already-created /usr/bin/env satisfies systemd's checks. Therefore, I consider this a bug of envfs rather than impermanence.

The fix is probably update the activation script to conditionally create /usr/bin/env depending on whether envfs is mounted?




### Steps to reproduce

Have root file system on a tmpfs (impermanence) and enable envfs. Reboot the system.

### Expected behaviour

System boots with both impermanence and envfs enabled

### Screenshots

_No response_

### Relevant log output

```console
[!!!!!] Refusing to run in unsupported environment where /usr/ is not populated.
systemd[1]: Freezing execution.
```

### Additional context

Reference: https://discourse.nixos.org/t/impermanence-25-05-not-populating-usr/64567

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.57, NixOS, 25.05 (Warbler), 25.05.20251113.3acb677`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - nixpkgs: `/nix/store/zb9wscd33psnx104xs09qf5y0pn6ijah-source`

### Notify maintainers

@Mic92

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
GitHub: https://github.com/NixOS/nixpkgs/issues/462556
