From: "schuelermine" <schuelermine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: System Noto Color Emoji font does not get preferred over Google Fonts package in Firefox, results in visual glitches
Date: Fri, 12 Sep 2025 11:18:00 +0000
Message-ID: <442341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/442341
X-GitHub-Login: schuelermine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

When adding `pkgs.google-fonts` to `fonts.packages`, the Noto Color Emoji font included in that package is preferred by Firefox over the Noto Color Emoji added by `fonts.enableDefaultPackages`, which leads to incorrect display of flag emoji that contain black flag parts when the text colour isn’t black (see https://github.com/googlefonts/noto-emoji/issues/480).

### Steps to reproduce
```nix
{ pkgs, ... }: {
  fonts = {
    packages = [ pkgs.google-fonts ];
    enableDefaultPackages = true;
  };
  environment.systemPackages = [ pkgs.firefox ];
}
```
### Expected behaviour

The system Noto Color Emoji should be preferred to the Google Fonts Noto Color Emoji

### Screenshots

https://github.com/user-attachments/assets/f0bd6566-68aa-4180-917c-312c1c2c47f3

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.16.4, NixOS, 25.11 (Xantusia), 25.11.20250830.d7600c7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `"nixos-24.11"`
 - nixpkgs: `/nix/store/8ly89qdcjh6pb5xamvq4vrzqnifwshn3-source`

### Notify maintainers

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/442341
