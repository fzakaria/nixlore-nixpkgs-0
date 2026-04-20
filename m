From: "rotonott" <rotonott@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: kdePackages.kate: split kwrite into a separate app
Date: Mon, 20 Apr 2026 13:10:31 +0000
Message-ID: <511733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/511733
X-GitHub-Login: rotonott
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

Currently, the `kdePackages.kate` derivation bundles both the `kate` and `kwrite` binaries and desktop files into a single default output. 

Because they are bundled, users who want to use Kate but want to exclude KWrite from their application launcher cannot do so using `environment.plasma6.excludePackages`. 

### Steps to reproduce

1. Install `kdePackages.kate` (or enable Plasma 6, which installs it by default).
2. Attempt to exclude KWrite using `environment.plasma6.excludePackages = [ pkgs.kdePackages.kwrite ]`.
3. Notice that `kdePackages.kwrite` does not exist as a standalone package, so that fails and KWrite remains in the app launcher.

### Expected behaviour
Kate and KWrite should be manageable as separate applications. A user should be able to keep Kate installed while excluding KWrite and vice-versa

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.0.0, NixOS, 26.05 (Yarara), 26.05pre980183.4bd9165a9165`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.95.1
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
 - channels(root): `"nixos, nixos-hardware"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`



### Notify maintainers

@ttuegel @FRidh @K900 @LunNova @NickCao @SuperSandro2000 @bkchr @ilya-fedin @mjm @nyanloutre @peterhoeg
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/511733
