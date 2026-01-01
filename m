From: "siphc" <siphc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: abaddon: GTK3 dependency failure
Date: Thu, 01 Jan 2026 08:20:16 +0000
Message-ID: <475821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/475821
X-GitHub-Login: siphc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

abaddon core dumps under Glib schema error "No GSettings schemas are installed on the system" when trying to summon a popup window i.e. clicking the file attach button. Setting environment variable `GSETTINGS_SCHEMA_DIR` according to [this module](https://github.com/thomX75/nixos-modules/tree/main/Glib-Schemas-Fix) in my `configuration.nix` file fixes the issue.

### Steps to reproduce

1. Launch abaddon with environment variable `GSETTINGS_SCHEMA_DIR` set to null.
2. Log in and connect as usual, navigate to any text channel.
3. Click the file attach button to the left of the textbox.

### Expected behaviour

Application does not exit, popup window renders on screen

### Screenshots

https://github.com/user-attachments/assets/b9635227-ab05-443c-89ac-593a76e96bf2

### Relevant log output
```console

```
### Additional context

As mentioned in the description, adding `pkgs.gtk3` to the user's `environment.systemPackages` and setting `GSETTINGS_SCHEMA_DIR` fixes the issue. This should be addressed in the package itself, however.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.59, NixOS, 25.11 (Xantusia), 25.11.650.8bb5646e0bed`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixos-25.11"`
 - nixpkgs: `/nix/store/z1dcmczhn4abgvm94nqmdm1lc4i2df4f-nixos-25.11/nixos`

### Notify maintainers

@GenericNerdyUsername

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
GitHub: https://github.com/NixOS/nixpkgs/issues/475821
