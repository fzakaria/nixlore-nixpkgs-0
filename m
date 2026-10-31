From: "knightpp" <knightpp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mesa: Cannot build without d3d12 and microsoft-experimental
Date: Sat, 31 Oct 2026 11:38:12 +0000
Message-ID: <581378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/581378
X-GitHub-Login: knightpp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

When overriding `mesa.override { galliumDrivers = ["radeonsi" "iris"] }` it fails after compilation.

I think this patch should be optional, run only when d3d12 is present in gallium drivers arg.
https://github.com/NixOS/nixpkgs/blob/e308874cc0a91d630335e3108872107953b63b8b/pkgs/development/libraries/mesa/default.nix#L358-L359



### Steps to reproduce

Override `mesa.override { galliumDrivers = ["radeonsi" "iris"] }` it fails after compiling

```
error: builder for '/nix/store/m6s5s6xnpwxd62jmz8prmn5gdndyq4b1-mesa-26.2.6.drv' failed to produce output path for output 'spirv2dxil' at "/nix/store/m6s5s6xnpwxd62jmz8prmn5gdndyq4b1-mesa-26.2.6.drv.chroot/root/nix/store/333n9lw59yg7nxlvgb0ifbm70m2h3xkg-mesa-26.2.6-spirv2dxil"
```

### Minimal reproducer

```nix

```

### Expected behaviour

it works

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

To fix it I need to specify `d3d12` gallium driver and `microsoft-experimental` in vulkanDrivers 

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.3.0, NixOS, 26.05 (Yarara), 26.05.20261021.da6dc0e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.9`
 - nixpkgs: `/nix/store/640irzgl08asrnjly4dspdbx8lz3cvqr-source`

### Notify maintainers

@K900 @vcunat 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/581378
