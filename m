From: "yuri-becker" <yuri-becker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: feishin: build fails due to installPhase looking for .app in wrong path
Date: Fri, 24 Oct 2025 17:00:27 +0000
Message-ID: <455297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/455297
X-GitHub-Login: yuri-becker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

Thankfull, https://github.com/NixOS/nixpkgs/pull/445926 updated Feishin. The new Feishin version builds into another directory (`dist/` instead of `release/builds/`). This has been correctly adjusted for Linux Builds, but not for Darwin.

### Steps to reproduce

1. Be on Nix-Darwin
2. Use the most recent version of Nix stable
3. `nix run "nixpkgs#feishin"`

### Expected behaviour

Package should build correctly

### Screenshots

_No response_

### Relevant log output

```console
buildPhase completed in 43 seconds
Running phase: installPhase
@nix { "action": "setPhase", "phase": "installPhase" }
cp: missing destination file operand after '/nix/store/wa5vis1x8lbhp4scyvglq7p1v011kz1h-feishin-0.21.2/Applications/'
Try 'cp --help' for more information.
```

### Additional context

_No response_

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.6.0, macOS 15.6`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/3qb1vcqah87n5hi5pd57m7jmjn78lpkb-source`

### Are you using nix-darwin?

Yes, I am using nix-darwin.

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+darwin%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/455297
