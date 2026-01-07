From: "pacjo" <pacjo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: zed-editor: Zed runs in broken environment, can't start some programs from integrated terminal
Date: Wed, 07 Jan 2026 10:53:57 +0000
Message-ID: <477699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/477699
X-GitHub-Login: pacjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

Hi, I'm having an issue where trying to launch some programs from Zed fails or behaves in a weird way. I'm experiencing this with Wireshark and a precompiled binary for another project.

Issue is most visible by running `groups` command from Zed which returns:
```bash
via ❄️  impure (nix-shell-env)
✦ ~ ❯ groups
users nogroup
```

there is impure note above, but I believe this to be a bug, since it happens when zed is run from application launcher and a fresh terminal. No direnv or envrc used.

### Steps to reproduce

1. Run zed from nixpkgs
2. Open terminal in Zed (ctrl+~)
3. run `groups`
4. see `nogroup` group, other groups missing

### Expected behaviour

Zed would run in an environment simillar to other packages. `groups` would return all groups.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

This doesn't happen when zed is run from the official flake (`nix run github:zed-industries/zed`).

While in my configuration I'm declaring `zed-editor-fhs` package I can reproduce this issue when running (I think a non fhs wrapped zed) with `nix run nixpkgs#zed-editor`.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.7, NixOS, 26.05 (Yarara), 26.05.20260102.fb7944c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2+2`
 - nixpkgs: `/nix/store/as8ksm9hafq3x3cvml95i5s092903kvk-source`

### Notify maintainers

@GaetanLepage @niklaskorz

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
GitHub: https://github.com/NixOS/nixpkgs/issues/477699
