From: "Arty-x-g" <Arty-x-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/limine: brandingColor option is broken on unstable
Date: Mon, 04 May 2026 15:13:07 +0000
Message-ID: <516543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/516543
X-GitHub-Login: Arty-x-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

The option for the branding color is available but broken. When set to anything it shows a black color. I may have found the cause: the option should manage the `interface_branding_color` option in limine.conf, but actually sets the integer value assigned to the `interface_branding_colour` option, which expects a Hex value. This means that, for example, setting `boot.loader.limine.style.interface.brandingColor = 3;` actually gets translated to `interface_branding_colour=000003`, messing up the setting.
References:

P.S.: i spoke with the maintainers of limine. The bug should be fixed as shown in the limine.nix file:

<https://github.com/NixOS/nixpkgs/blob/release-25.11/nixos/modules/system/boot/loader/limine/limine.nix#L269> -- old, broken.

<https://github.com/NixOS/nixpkgs/blob/nixos-unstable/nixos/modules/system/boot/loader/limine/limine.nix#L269> -- new, correct.

I am using flakes and have only nixos-unstable as my input, but i am still pulling the broken version.

### Steps to reproduce

Enable the limine boot loader and modify the following option to any (integer) value:
`boot.loader.limine.style.interface.brandingColor`

### Expected behaviour

Whatever integer value from 0 to 7 is set, the branding color remains black.

### Screenshots

https://github.com/user-attachments/assets/f3a55c93-9e1e-4b93-937b-28dddcd0934f

https://github.com/user-attachments/assets/c2c35fd6-9ab0-4021-984a-47f2ad96fdb5

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata
```
this path will be fetched (16.4 KiB download, 59.9 KiB unpacked):
  /nix/store/w708nqm6lvvikrq8d3x45g96hzfij0r8-stdenv-linux
copying path '/nix/store/w708nqm6lvvikrq8d3x45g96hzfij0r8-stdenv-linux' from 'https://cache.nixos.org'...
 - system: "x86_64-linux"
 - host os: "Linux 7.0.3, NixOS, 26.05 (Yarara), 26.05.20260430.15f4ee4"
 - multi-user?: "yes"
 - sandbox: "yes"
 - version: "nix-env (Nix) 2.34.6"
 - channels(root): "nixos"
 - nixpkgs: /nix/store/wjfxdzblindbl9sp2hbwhi4iyh5jh348-source
```
### Notify maintainers

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/516543
