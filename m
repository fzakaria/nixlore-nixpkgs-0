From: "dyegoaurelio" <dyegoaurelio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nodejs_20: `npx` broken: ENOENT on `nodejs-slim/lib`
Date: Sat, 02 May 2026 14:39:55 +0000
Message-ID: <515889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/515889
X-GitHub-Login: dyegoaurelio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

Since commit 68381b5152272ff2884d557dd1f58851d0006bd7`npx` fails when attempting to install and run packages on `nodejs_20`.

I'm not sure if this is worth fixing given the Node.js 20 EOL tracked in #515284, but reporting regardless with the bisect result in case it's useful.

### Steps to reproduce
```bash
# Broken — the commit that introduced the regression
➜ ~ nix shell github:NixOS/nixpkgs/68381b5152272ff2884d557dd1f58851d0006bd7#nodejs_20 -c npx -y cowsay hello
npm error code ENOENT
npm error syscall lstat
npm error path /nix/store/r4y4hc3h3akjcmxgv5f6c6kqjx7bi86p-nodejs-slim-20.20.0/lib
npm error errno -2
npm error enoent ENOENT: no such file or directory, lstat '/nix/store/r4y4hc3h3akjcmxgv5f6c6kqjx7bi86p-nodejs-slim-20.20.0/lib'
npm error enoent This is related to npm not being able to find a file.
npm error enoent
npm error A complete log of this run can be found in: /home/dyego/.npm/_logs/2026-05-02T14_38_48_649Z-debug-0.log


# Broken — nixos-unstable (15f4ee454b1d as of 2026-05-02)
➜ ~ nix shell github:NixOS/nixpkgs/nixos-unstable#nodejs_20 -c npx -y cowsay hello
npm error code ENOENT
npm error syscall lstat
npm error path /nix/store/5qxalidwnlrsrnp3x965sb3163x1y4fj-nodejs-slim-20.20.2/lib
npm error errno -2
npm error enoent ENOENT: no such file or directory, lstat '/nix/store/5qxalidwnlrsrnp3x965sb3163x1y4fj-nodejs-slim-20.20.2/lib'
npm error enoent This is related to npm not being able to find a file.
npm error enoent
npm error A complete log of this run can be found in: /home/dyego/.npm/_logs/2026-05-02T14_09_53_446Z-debug-0.log

```
### Expected behaviour

that `npx` works
```
npx -y cowsay hello

 _______
< hello >
 -------
        \   ^__^
         \  (oo)\_______
            (__)\       )\/\
                ||----w |
                ||     ||
```
### Screenshots

_No response_

### Relevant log output
```console
# Working — parent commit, before the corepack output change
➜ ~  nix shell github:NixOS/nixpkgs/dbcb81f67b5f#nodejs_20 -c npx -y cowsay hello
 _______
< hello >
 -------
        \   ^__^
         \  (oo)\_______
            (__)\       )\/\
                ||----w |
                ||     ||


# Working — release-25.11 (8d9115013055 as of 2026-05-02), never received this change
➜ ~ nix shell github:NixOS/nixpkgs/release-25.11#nodejs_20 -c npx -y cowsay hello
 _______
< hello >
 -------
        \   ^__^
         \  (oo)\_______
            (__)\       )\/\
                ||----w |
                ||     ||
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.19.11, NixOS, 25.11 (Xantusia), 25.11.9067.54170c54449e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.4`
 - channels(root): `"nixos-25.11, nixpkgs-unstable"`
 - nixpkgs: `/nix/store/9df564facn4vqsg8w5sw8k3g82wha28s-nixos-25.11/nixos`

### Notify maintainers

@aduh95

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
GitHub: https://github.com/NixOS/nixpkgs/issues/515889
