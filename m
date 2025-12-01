From: "srd424" <srd424@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: xfce4-session: doesn't handle gnome-keyring -> gcr_4 migration for ssh-agent
Date: Mon, 01 Dec 2025 09:22:03 +0000
Message-ID: <466769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/466769
X-GitHub-Login: srd424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

gnome-keyring isn't enabled by default in our XFCE module, but xfce does include code to handle it (Preferences -> Session and Startup -> Enable GNOME services.) #379731 breaks this, but realistically I think this is probably an upstream bug one way or another - xfce should probably finally move to being systemd started, or at least import its environment variables? I was wondering though if we should work around it somehow? Maybe do similar to #416878, but gated on gnome-keyring / gcr being enabled?

### Steps to reproduce

Migrate an XFCE-based Nixos 25.05 desktop with gnome-keyring enabled and used for ssh to 25.11.

### Expected behaviour

an automatically unlocked ssh agent should continue to work after the upgrade

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.9, NixOS, 25.11 (Xantusia), 25.11.20251130.d542db7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/lml5bxg41g6ngpaj7by2b8a8kb9jiaya-source`

### Notify maintainers

xfce-team: @bobby285271 @romildo @muscaln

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
GitHub: https://github.com/NixOS/nixpkgs/issues/466769
