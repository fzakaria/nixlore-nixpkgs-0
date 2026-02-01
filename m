From: "sheeeng" <sheeeng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: rust-docs
Date: Sun, 01 Feb 2026 19:50:20 +0000
Message-ID: <486012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/486012
X-GitHub-Login: sheeeng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

See logs from installing latest `rust-docs`.

### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

_No response_

### Relevant log output

```console
$ sudo nix run github:lnl7/nix-darwin -- switch --flake ~/github/sheeeng/nix  --print-build-logs --show-trace --verbose --cores 2 --max-jobs 2 2>&1 \
| nix run nixpkgs#nix-output-monitor
building the system configuration...
Nix (Determinate Nix 3.15.1) 2.33.0
...
building '/nix/store/bh17z9srhajn7jb7675n6v4czlx7zmvk-rust-docs-nightly-latest-2026-02-01.drv'...
rust-docs-nightly-latest> Running phase: unpackPhase
rust-docs-nightly-latest> unpacking source archive /nix/store/l0q7961bl461km3qmnmi5pnpmzq8rmq2-rust-docs-nightly-aarch64-apple-darwin.tar.gz
rust-docs-nightly-latest> source root is rust-docs-nightly-aarch64-apple-darwin
rust-docs-nightly-latest> /nix/store/kadgci668drg4iadff84lqr2dxx1x838-stdenv-darwin/setup: line 1312:   102 Killed: 9                  chmod -R u+w -- "$sourceRoot"
error: Cannot build '/nix/store/bh17z9srhajn7jb7675n6v4czlx7zmvk-rust-docs-nightly-latest-2026-02-01.drv'.
       Reason: builder failed with exit code 137.
       Output paths:
         /nix/store/f4yfyjvzn53rvbll596j1l2l2zrq4p3b-rust-docs-nightly-latest-2026-02-01
       Last 4 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/l0q7961bl461km3qmnmi5pnpmzq8rmq2-rust-docs-nightly-aarch64-apple-darwin.tar.gz
       > source root is rust-docs-nightly-aarch64-apple-darwin
       > /nix/store/kadgci668drg4iadff84lqr2dxx1x838-stdenv-darwin/setup: line 1312:   102 Killed: 9                  chmod -R u+w -- "$sourceRoot"
       For full logs, run:
         nix log /nix/store/bh17z9srhajn7jb7675n6v4czlx7zmvk-rust-docs-nightly-latest-2026-02-01.drv
error: Cannot build '/nix/store/4l76mdh17hsjin6xbj1py5sn91p7z2b6-home-manager-applications.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/35m446kvamsa6fq5zdh2aziy8abrn1dx-home-manager-applications
error: Cannot build '/nix/store/77wy48iygqf77v4nclfw0f1vzdwd402z-home-manager-fonts.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/h6101ziax1w8a5jqamvf9mzxgvr8valc-home-manager-fonts
error: Cannot build '/nix/store/fknbh8kqzbi1rffr380rqar3pc2nf80c-home-manager-path.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/3r9p4v8rk8k7biw5mn47xs9kr7l45y1p-home-manager-path
error: Cannot build '/nix/store/jf397fzgsz086p950zxxjqz39hris2km-home-manager-generation.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/379hwpa2ry31gpny6190420ldwnv4zcc-home-manager-generation
error: Cannot build '/nix/store/5v6zs578s2j9z9970a3ykdnzizi98pn1-user-environment.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/s649khgyy9gkgs0rqy91x736q6f63cbj-user-environment
error: Cannot build '/nix/store/4z5ljahqcfx1firdrxshvfnvk9jb1xgf-activation-leonardlee.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/wy7vfm4b8ixpbr0my6410l3kgl65zv0d-activation-leonardlee
❌ git+file:///Users/leonardlee/github/sheeeng/nix#darwinConfigurations.TP95V9LWWL.system
error: Cannot build '/nix/store/hv3w0799kxvf61bfj16yrxg0xmwis7ac-darwin-system-26.05.0fc4e7a.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/pw5ms8llrbbifr6s9l6ciqr62k597dsc-darwin-system-26.05.0fc4e7a
┏━ Dependency Graph:
┃          ┌─ ⏸ home-manager-applications waiting for 1 ⏵
┃       ┌─ ⏸ activation-script
┃       │     ┌─ ⏸ home-manager-fonts waiting for 1 ⏵
┃       │  ┌─ ⏸ hm_LibraryFonts.homemanagerfontsversion
┃       │  ├─ ⏸ hm_fontconfigconf.d10hmfonts.conf waiting for 1 ⏵
┃       ├─ ⏸ home-manager-files
┃    ┌─ ⏸ home-manager-generation
┃ ┌─ ⏸ activation-leonardlee
┃ │        ┌─ ⏵ rust-docs-nightly-latest-2026-02-01 ⏱ 34s (∅ 43s)
┃ │     ┌─ ⏸ home-manager-path
┃ │  ┌─ ⏸ user-environment
┃ ├─ ⏸ etc
┃ ⏸ darwin-system-26.05.0fc4e7a
┣━━━ Builds
┗━ ∑ ⏵ 1 │ ✔ 0 │ ⏸ 12 │ Finished at 20:41:02 after 42s
```

### Additional context

_No response_

### System metadata

```console
$ nix shell nixpkgs#nix-info --command nix-info --markdown
 - system: `"aarch64-darwin"`
 - host os: `Darwin 25.2.0, macOS 26.2`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.31.3`
 - nixpkgs: `/nix/store/19n52d86cl95nj8jp5rgrh36sl762fba-source`
```

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/486012
