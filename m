From: "mio-aotearoa" <mio-aotearoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gnome-text-editor, trayscale, gnome-calculator and more: gnome/gtk programs icons missing on darwin
Date: Mon, 13 Oct 2025 05:30:09 +0000
Message-ID: <451564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/451564
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

gtk programs icons missing

### Steps to reproduce

Install one of following packages on darwin-aarch64:
+ trayscale
+ gnome-text-editor
+ gnome-calculator

See icons missing

### Expected behaviour

icons

### Screenshots
gnome-text-editor:
https://github.com/user-attachments/assets/d7531d1e-8489-45e6-a04b-3cf9c1dacf4d

trayscale:

https://github.com/user-attachments/assets/ea0539a7-64db-4a7e-a78f-dc70586c9598

gnome-calculator:

https://github.com/user-attachments/assets/691d3493-fce5-428f-9fb1-9a5560d47349

### Relevant log output
```console
$ gnome-text-editor
Fontconfig error: Cannot load default config file: No such file: (null)
```
### Additional context

I tried adding following to home-manager configuration. icons still missing.
```

  # https://discourse.nixos.org/t/icons-missing-in-gnome-applications/49835/7
  gtk = {
    enable = true;
    #Icon Theme
    iconTheme = {
      package = pkgs.adwaita-icon-theme;
      name = "Adwaita";
      # package = pkgs.kdePackages.breeze-icons;
      # name = "Breeze-Dark";
    };
  };
```
### System metadata

 nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.6.0, macOS 15.7.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/9ipwlv6j5zbywcsj6nm2y7bgn9arcxk3-source`

### Are you using nix-darwin?

Yes, I am using nix-darwin.

### Notify maintainers

@NixOS/gnome @NixOS/darwin-core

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
GitHub: https://github.com/NixOS/nixpkgs/issues/451564
