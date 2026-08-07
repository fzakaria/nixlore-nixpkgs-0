From: "kaveh-ahmadian" <kaveh-ahmadian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: make-initrd-ng: fails on NixOS 26.05+ due to ncurses 6.6 case-hack broken symlinks in initrd
Date: Fri, 07 Aug 2026 09:05:48 +0000
Message-ID: <550124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/550124
X-GitHub-Login: kaveh-ahmadian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

`make-initrd-ng` fails when building the initrd on NixOS 26.05+ (also checked with unstable 26.11) with the error: `failed to get symlink metadata for ".../share/terminfo/l/linux"` — `No such file or directory (os error 2)`.

The `terminfo.nix` module creates symlinks in the initrd pointing to `${pkgs.ncurses}/share/terminfo/l/linux`, but with ncurses 6.6, the actual file is stored under a Nix case-hack path: `${pkgs.ncurses}/share/terminfo/l~nix~case~hack~1/linux`. The symlink target doesn't exist, and `make-initrd-ng` uses `symlink_metadata()` (which does not follow symlinks) on the non-existent target path, causing a build failure.

### Steps to reproduce

1. Use nixpkgs `nixos-26.05` or later (which includes ncurses 6.6)
2. Build any NixOS VM configuration that includes the default `terminfo.nix` module (all standard NixOS configs do):
   ```bash
   nix build --expr '
     let f = builtins.getFlake "github:NixOS/nixpkgs/nixos-26.05"; in
     f.outputs.nixosConfigurations."aarch64-linux".config.system.build.vm
   '
   ```
   (or use `nixos-rebuild` / `nix flake check` with a config that builds the initrd)
3. The `initrd-linux-*.drv` derivation fails with the symlink metadata error

### Expected behaviour

The initrd should build successfully. The terminfo symlinks in the initrd should point to the correct case-hack path (`l~nix~case~hack~1/linux`) or the `terminfo.nix` module should account for Nix case-hack paths when creating initrd symlinks.

### Screenshots

_No response_

### Relevant log output

```console
/etc/terminfo/l/linux -> /nix/store/9hbfpx66nmjqy4sp3z8wjyf7fss9x8bl-ncurses-6.6/share/terminfo/l/linux

Error: failed to get symlink metadata for "/nix/store/9hbfpx66nmjqy4sp3z8wjyf7fss9x8bl-ncurses-6.6/share/terminfo/l/linux"

Caused by:
    No such file or directory (os error 2)

Location:
    src/main.rs:251:22
```

### Additional context

- With regards to the log output above, the actual file exists at: `/nix/store/.../ncurses-6.6/share/terminfo/l~nix~case~hack~1/linux`.
- This affects all architectures — it's not macOS-specific. The bug is in the interaction between `terminfo.nix` (which creates symlinks with non-case-hack paths) and `make-initrd-ng` (which calls `symlink_metadata()` on the symlink target). On Linux, the error message is the same; it was initially discovered when building with the Determinate Native Linux Builder (NLB) on macOS, but it reproduces on native Linux builds too.
- Only `l/linux` is affected — the `v/vt100`, `v/vt102`, `v/vt220` symlinks work fine because `v` doesn't have case-hack conflicts.
- Workaround: Add `boot.initrd.systemd.contents = { "/etc/terminfo/l/linux".source = lib.mkForce "${pkgs.ncurses}/share/terminfo/l~nix~case~hack~1/linux"; };` to the NixOS config.
- nixpkgs commit ac62194 (nixos-25.05, ncurses 6.5) does not have this issue.
- Assisted-by: pi-coding-agent using Poolside Laguna S 2.1 via OpenRouter

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 25.5.0, macOS 26.5`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Determinate Nix 3.21.0) 2.34.6`
 - nixpkgs: `/nix/store/aiapnjc6w07cz0jxy8s3j8cg1vfh1k8b-source`

### Notify maintainers

@dasJ @ElvishJerricco @K900 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/550124
