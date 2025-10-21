From: "bentalexanderhaase" <bentalexanderhaase@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: citrix_workspace: installation not wokring anymore due to removed 'webkitgtk_4_0' dependency
Date: Tue, 21 Oct 2025 09:48:42 +0000
Message-ID: <454151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/454151
X-GitHub-Login: bentalexanderhaase
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

Due to commit https://github.com/NixOS/nixpkgs/commit/899fd8a26cb3974bdd63caed554e47c8858e20f7 and the removal of `webkitgtk_4_0` the package installation is broken, leaving me and others without any (simple) way to get a current citrix-workspace version running.

### Steps to reproduce

In `/etc/nixos/configuration.nix` add:
```nix
  # Allow unstable packages.
  nixpkgs.config = {
    packageOverrides = pkgs: {
      unstable = import <nixpkgs-unstable> {
        config = config.nixpkgs.config;
      };
    };
  };

  nixpkgs.config.permittedInsecurePackages = [
    "libsoup-2.74.3"
  ];

  # List packages installed in system profile. To search, run:
  # $ nix search wget
  environment.systemPackages = with pkgs; [
  #  vim # Do not forget to add an editor to edit configuration.nix! The Nano editor is also installed by default.
  #  wget
     <...>
     unstable.citrix_workspace

  ];
```
run `nixos-rebuild switch`, build fails due to missing dependency.

### Expected behaviour

successful installation of citrix-workspace

### Screenshots

_No response_

### Relevant log output
```console
[...]
User install mode.
\nSelect a setup option:\n\n 1. Install Citrix Workspace app for Linux 25.05.0.44\n 2. Remove Citrix Workspace app for Linux 25.05.0.44\n 3. Quit Citrix Workspace app for Linux 25.05.0.44 setup\n
Enter option number 1-3 [1]: \nPlease enter the directory in which Citrix Workspace app for Linux is to be installed.\n[default -i /nix/store/4n7mqr436pjn81jvqrlwzm4kfknhn1fr-citrix-workspace-25.05.0.44/opt/citrix-icaclient] \nor type "quit" to abandon the installation: \nThe parent directory -i /nix/store/4n7mqr436pjn81jvqrlwzm4kfknhn1fr-citrix-workspace-25.05.0.44/opt does not exist.\nDo you want to create it? [default y]: \nYou have chosen to install Citrix Workspace app for Linux 25.05.0.44 in -i /nix/store/4n7mqr436pjn81jvqrlwzm4kfknhn1fr-citrix-workspace-25.05.0.44/opt/citrix-icaclient.
\nThis is not the default location. You must set environment variable\nICAROOT to this location after installation has completed, for example:\n\nexport ICAROOT=-i "/nix/store/4n7mqr436pjn81jvqrlwzm4kfknhn1fr-citrix-workspace-25.05.0.44/opt/citrix-icaclient"
\nProceed with installation? [default nWARNING: One of the prerequisites required for installation is not present- "libwebkit2gtk-4.0.so.37" not found. Citrix Workspace app (Self Service) may not work.\nDo you want to proceed with the installation..[default n]: 
Installation proceeding...
\nChecking available disk space ...
[...]
```
### Additional context

_No response_

### System metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.0-rc2, NixOS, 25.05 (Warbler), 25.05.811497.33c6dca0c0cb`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - channels(root): `"nixos-25.05, nixpkgs-unstable"`
 - nixpkgs: `/nix/store/fi8hp0d5i62ny4n7pbw3nbx3c8zdzd8w-nixos-25.05/nixos`
```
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
GitHub: https://github.com/NixOS/nixpkgs/issues/454151
