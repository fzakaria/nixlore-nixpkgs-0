From: "ShawkMusic" <ShawkMusic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Multiple packages won't open anymore after rebuild (chromium, vesktop, signal-desktop, gimp)
Date: Sat, 07 Feb 2026 20:00:35 +0000
Message-ID: <488074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/488074
X-GitHub-Login: ShawkMusic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

chromium, vesktop, signal-desktop, and gimp don't work anymore.

Getting these errors when I rebuild the system:
```
Could not parse file "/nix/store/2dh0x5585glc0fxf4dd63bm9pdpdfm37-user-environment/share/applications/chromium-browser.desktop": Key file does not have group ?Desktop Entry?
Could not parse file "/nix/store/2dh0x5585glc0fxf4dd63bm9pdpdfm37-user-environment/share/applications/vesktop.desktop": Key file does not have group ?Desktop Entry?
Could not parse file "/nix/store/2dh0x5585glc0fxf4dd63bm9pdpdfm37-user-environment/share/applications/signal.desktop": Key file does not have group ?Desktop Entry?
Could not parse file "/nix/store/2dh0x5585glc0fxf4dd63bm9pdpdfm37-user-environment/share/applications/gimp.desktop": Key file does not have group ?Desktop Entry?
```
And when I try to open them through taskbar shortcuts, it says this:

https://github.com/user-attachments/assets/048373ce-6a6f-4204-9c9f-92fb11789715

When I try to run it, it says this: (and none of them actually run)
```
[g@nix-desktop ~]$ gimp                                               
gimp: error while loading shared libraries: /nix/store/yxcv0rial83vk13vxgi1cg80zqkdf7n5-gimp-3.0.6/lib/libgimpbase-3.0.so.0: file too short
[g@nix-desktop ~]$ signal-desktop -h
[g@nix-desktop ~]$ chromium-browser 
/etc/profiles/per-user/g/bin/chromium-browser: line 25: exec: /nix/store/rkj0f7xd6vgj12imzgfql8znd75p1vdz-chromium-unwrapped-144.0.7559.109/libexec/chromium/chromium: cannot execute: Exec format error
[g@nix-desktop ~]$ chromium         
/etc/profiles/per-user/g/bin/chromium: line 25: exec: /nix/store/rkj0f7xd6vgj12imzgfql8znd75p1vdz-chromium-unwrapped-144.0.7559.109/libexec/chromium/chromium: cannot execute: Exec format error
[g@nix-desktop ~]$ vesktop 
```
When I open `/nix/store/2dh0x5585glc0fxf4dd63bm9pdpdfm37-user-environment/share/applications/gimp.desktop` (or any other of the .desktop files), it's completely empty

https://github.com/user-attachments/assets/cb3bc78e-13d5-4030-b489-eedbe9cc7ba8

And `/nix/store/yxcv0rial83vk13vxgi1cg80zqkdf7n5-gimp-3.0.6/lib/libgimpbase-3.0.so.0` is empty too

https://github.com/user-attachments/assets/2f578f2a-ed67-49b2-9b13-6aa83e82755d

### Steps to reproduce

Run `sudo nixos-rebuild switch`

### Expected behaviour

The programs work and run normally

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

If I boot the system from an earlier generation, it all works fine. But if I run `sudo nixos-rebuild switch`, the programs don't work anymore.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.7, NixOS, 26.05 (Yarara), 26.05pre940249.00c21e4c93d9`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - channels(root): `"nixos, nixpkgs"`
 - nixpkgs: `/nix/store/llhibzryynaf3kh6yyi4wyr5j5814qjv-nixos/nixos`

### Notify maintainers

vesktop: @getchoo @Scrumplex @vgskye @pluiedev
chromium: @networkException @emilylange
signal-desktop: @eclairevoyant @marcin-serwin @teutat3s
gimp: @jtojnar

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
GitHub: https://github.com/NixOS/nixpkgs/issues/488074
