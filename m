From: "xenicle" <xenicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Bitwig Studio: Fails to open desktop windows when exporting
Date: Sat, 15 Nov 2025 03:23:47 +0000
Message-ID: <461804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/461804
X-GitHub-Login: xenicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

Since last update, on stable Nixos 25.05, unstable Bitwig Studio fail to open desktop windows (in my case Budgie) when trying to export it seems to be linked to pango version.

### Steps to reproduce

Update Nixos pkgs
Create new project
Try to export audio
The desktop dialogue to select where to export doesn't open

### Expected behaviour

The desktop dialogue to select where to export open when exporting audio

### Screenshots

_No response_

### Relevant log output

```console
/nix/store/akkmsnh6gr3wzhrxq2xigyjq5b3cmwzp-bitwig-studio-unwrapped-5.3.13/libexec/bin/show-file-dialog-gtk3: symbol lookup error: /nix/store/0fm6p8gpz61dns8g6s18wva6q3dhvsa9-pango-1.57.0/lib/libpangoft2-1.0.so.0: undefined symbol: FcConfigSetDefaultSubstitute
```

### Additional context

I tried this to correct the problem but it steel there :
```
environment.systemPackages = with pkgs; [
...
  unstable.bitwig-studio
  (unstable.bitwig-studio5-unwrapped.override { pango = pkgs.pango; })
...
```

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.57, NixOS, 25.05 (Warbler), 25.05.20251113.3acb677`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - channels(root): `"musnix, nixos-25.05, nixos-unstable"`
 - nixpkgs: `/nix/store/zb9wscd33psnx104xs09qf5y0pn6ijah-source`


### Notify maintainers

@bfortz 
@michalrus 
@mrVanDalo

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
GitHub: https://github.com/NixOS/nixpkgs/issues/461804
