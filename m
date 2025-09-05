From: "Zaczero" <Zaczero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: warp-terminal: Broken font discovery
Date: Fri, 05 Sep 2025 11:31:52 +0000
Message-ID: <440398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/440398
X-GitHub-Login: Zaczero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

Font discovery is not working for me. Only "Hack (default)" is available.

### Steps to reproduce

1. Settings > Appearance > Text
2. Click on "Terminal font" dropdown

### Expected behaviour

I want to be able to choose from all of the installed fonts.

### Screenshots

https://github.com/user-attachments/assets/7eebbeb0-f018-4729-aee0-14349c390843

### Relevant log output
```console

```
### Additional context

Seems like an upstream issue: https://github.com/warpdotdev/Warp/issues/5793.

I was able to fix the issue by forcefully linking libfontconfig in runtime:
```
      wrapProgram $out/bin/warp-terminal \
        --set LD_LIBRARY_PATH "${
          lib.makeLibraryPath [
            fontconfig
          ]
        }" \
        ${lib.optionalString waylandSupport "--set WARP_ENABLE_WAYLAND 1"}
```
I can contribute this patch in a PR if this indeed is an issue and if there is no better way to resolve it.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.44-xanmod1, NixOS, 25.05 (Warbler), 25.05.809350.0e6684e6c575`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(user): `""`
 - channels(root): `"nixos-25.05, nixos-unstable"`
 - nixpkgs: `/nix/store/sccn471n09ql4h7933hvd0hvynylkdmr-nixos-25.05/nixos`

### Notify maintainers

@imadnyc @FlameFlag @johnrtitor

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
GitHub: https://github.com/NixOS/nixpkgs/issues/440398
