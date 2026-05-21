From: "adamscott" <adamscott@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: angle: `pkgsStatic.angle` fails to build
Date: Thu, 21 May 2026 14:49:55 +0000
Message-ID: <522683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/522683
X-GitHub-Login: adamscott
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

`nixpkgs#pkgsStatic.angle` fails to build due to the unconditional use of `stdenv.hostPlatform.extensions.sharedLibrary` during the build process.
`sharedLibrary` is not an attribute of `stdenv.hostPlatform.extensions` when `stdenv.hostPlatform.isStatic` is `true`.

### Steps to reproduce

1. Run `nixpkgs#pkgsStatic.angle`.
2. See that it errors out.

### Expected behaviour

1. Run `nixpkgs#pkgsStatic.angle`.
2. See that it built correctly.

### Screenshots

_No response_

### Relevant log output

```console
❯ nix build "nixpkgs#pkgsStatic.angle"
warning: unknown setting 'allow-unsupported-system'
error:
       … while calling the 'derivationStrict' builtin
         at «nix-internal»/derivation-internal.nix:38:12:
           37|
           38|   strict = drvFunc drvAttrs;
             |            ^
           39|

       … while evaluating derivation 'angle-static-arm64-apple-darwin-7258'
         whose name attribute is located at «github:NixOS/nixpkgs/d99b013»/pkgs/stdenv/generic/make-derivation.nix:624:11

       … while evaluating attribute 'installPhase' of derivation 'angle-static-arm64-apple-darwin-7258'
         at «github:NixOS/nixpkgs/d99b013»/pkgs/by-name/an/angle/package.nix:134:3:
          133|
          134|   installPhase = ''
             |   ^
          135|     runHook preInstall

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: attribute 'sharedLibrary' missing
       at «github:NixOS/nixpkgs/d99b013»/pkgs/by-name/an/angle/package.nix:138:10:
          137|     install -v -m755 -D \
          138|       *${stdenv.hostPlatform.extensions.sharedLibrary}* \
             |          ^
          139|       -t "$out/lib"
```

### Additional context

_No response_

### System metadata

```
warning: unknown setting 'allow-unsupported-system'
unpacking 'https://flakehub.com/f/DeterminateSystems/nixpkgs-weekly/%2A.tar.gz' into the Git cache...
this path will be fetched (1.7 KiB download, 4.3 KiB unpacked):
  /nix/store/bxc8fihgw9h5vjwrpqd4cgl1wdvwpg61-nix-info
copying path '/nix/store/bxc8fihgw9h5vjwrpqd4cgl1wdvwpg61-nix-info' from 'https://cache.nixos.org'...
warning: unknown setting 'allow-unsupported-system'
 - system: `"aarch64-darwin"`
 - host os: `Darwin 25.5.0, macOS 26.5`
 - multi-user?: `yes`
 - sandbox: `no`
warning: unknown setting 'allow-unsupported-system'
 - version: `nix-env (Determinate Nix 3.20.0) 2.34.6`
 - nixpkgs: `/nix/store/77dbgds155bbz3vd3qywq1sii07i5ljs-source`

```

### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/522683
