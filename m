From: "aswils" <aswils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vue-language-server: node_modules are empty
Date: Wed, 24 Sep 2025 13:31:47 +0000
Message-ID: <445795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/445795
X-GitHub-Login: aswils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

The latest builds of vue-language-server no longer provide installed packages, aka the node_modules directories are empty. I believe this is a result of recent changes to pnpm, as I have both tested various commits in the unstable branch and I have tried using overlays to change the version of vue-language-service to 3.0.6 (previously working in nixpkgs) and 3.0.8 (latest upstream, not available in nixpkgs yet).

[Just before latest vue-language-server update](https://github.com/NixOS/nixpkgs/commit/35111a5b922f69bc287112d36ae8bf606db1d96f): working
[Latest vue-language-server update](https://github.com/NixOS/nixpkgs/commit/b87ebfa9dae9776285fb1cd14da516c58c730257): working
[Just before pnpm update](https://github.com/NixOS/nixpkgs/commit/048ead43577691ac576fc4ab9ce3bc992db5a2ae): working
[Update to pnpm](https://github.com/NixOS/nixpkgs/commit/2b289458b844d9b75f4facc65a8f4d3ea1cff578): broken

Changing the installed versions of vue-language-server via an overlay does not fix the issue.

### Steps to reproduce

After installing the latest version of vue-language-server in unstable and take a look inside the directory built into the store. I am specifically concerned with the provided language-server package, as that is what I use via neovim.

`ls /nix7store/<hash>-vue-language-server-3.0.7/lib/language-tools/packages/language-server/node_modules/` is empty.

In addition you could try using the language server through neovim, although I do not think it is necessary. Happy to provide reproducible configurations if needed.

### Expected behaviour

The provided packages should be installed and dependencies placed in the node_modules directories.

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

Tested on two systems:

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.48, NixOS, 25.05 (Warbler), 25.05.20250920.b2a3852`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - nixpkgs: `/nix/store/gg9fmyvsizavv6x9srffip7kky023x07-source`

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.87.2-microsoft-standard-WSL2, NixOS, 25.05 (Warbler), 25.05.20250923.d1d8831`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - channels(root): `"nixos-24.11, nixos-wsl"`
 - nixpkgs: `/nix/store/8f82n9hqi52fk1i2fvznh4qd85a4g595-source`

### Notify maintainers

@friedow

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
GitHub: https://github.com/NixOS/nixpkgs/issues/445795
