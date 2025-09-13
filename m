From: "dogrizz" <dogrizz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: catppuccin-sddm-1.1.2: fail to set up background
Date: Sat, 13 Sep 2025 22:42:50 +0000
Message-ID: <442758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/442758
X-GitHub-Login: dogrizz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

Fail to set up background on catppuccin-sddm theme as all substitutions fail on empty theme.conf file.
```
  environment.systemPackages = [(
    pkgs.catppuccin-sddm.override {
      flavor = "mocha";
      font  = "Noto Sans";
      fontSize = "9";
      background = "${./background.png}";
      loginBackground = false;
    }
  )];
```
This defaults to mocha-mauve
Fails with:
```
substituteStream() in derivation catppuccin-sddm-1.1.2: ERROR: pattern CustomBackground=\"false\" doesn't match anything in file '/nix/store/mz4yba4qhfbr7mryby3lm4qg3yrkwa1d-catppuccin-sddm-1.1.2/share/sddm/themes/catppuccin-mocha-mauve/theme.conf'
```

When I cat the theme file mentioned, it's empty.

### Steps to reproduce

```
  environment.systemPackages = [(
    pkgs.catppuccin-sddm.override {
      flavor = "mocha";
      font  = "Noto Sans";
      fontSize = "9";
      background = "${./background.png}";
      loginBackground = false;
    }
  )];
```

### Expected behaviour

I expect package to build and use my background file /etc/nixos/background.png

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.16.4, NixOS, 25.11 (Xantusia), 25.11pre855242.d0fc30899600`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/400jlaaq5ixrw19ivcl5sfwri43vvzbc-nixos/nixos`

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
GitHub: https://github.com/NixOS/nixpkgs/issues/442758
