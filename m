From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: firefox: needs to be build locally when config.rocmSupport is enabled
Date: Thu, 06 Nov 2025 10:05:51 +0000
Message-ID: <459100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/459100
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

I assume that is similar issue to https://github.com/NixOS/nixpkgs/issues/440210, now that we are using the system `onnxruntime` (since https://github.com/NixOS/nixpkgs/pull/436667) and enabling this package is affected by `config.rocmSupport`:

https://github.com/NixOS/nixpkgs/blob/38488b583f4c17c81c37bf2e22caf1193dea817b/pkgs/by-name/on/onnxruntime/package.nix#L29C24-L29C35

Not sure what to do here. Is there something similar https://github.com/NixOS/nixpkgs/blob/8d5a0bb193d278c635d9031db75f38919dab0af8/pkgs/top-level/release-cuda.nix#L89 for ROCm?

### Steps to reproduce

- Set `nixpkgs.config.rocmSupport = true`
- Set `programs.firefox.enable = true`
- `nixos-rebuild build`

### Expected behaviour

Firefox should be available from the binary cache independently of the user system configuration.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.11.0-1018-azure, Ubuntu, 24.04.3 LTS (Noble Numbat), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.32.1`
 - nixpkgs: `/nix/store/9zf8254ag9jsh8kwx625iqy0pp5iph6g-source`

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/459100
