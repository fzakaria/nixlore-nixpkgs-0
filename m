From: "egasimus" <egasimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: krita: creates multiple `.desktop` units
Date: Thu, 13 Nov 2025 22:03:05 +0000
Message-ID: <461381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/461381
X-GitHub-Login: egasimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

Krita is the only application which generates tens of `.desktop` units.

### Steps to reproduce

I have Krita from nixpkgs.
```
# ls -al `which krita`
lrwxrwxrwx 1 root root 66 Jan  1  1970 /run/current-system/sw/bin/krita -> /nix/store/3qa5gisrvz82h870y7lkh2rpynmpfs0k-krita-5.2.13/bin/krita
```
When I list all application shortcuts created by it, I see all of these:
```
# ls /run/current-system/sw/share/applications/ | grep krita
krita_brush.desktop
krita_csv.desktop
krita_exr.desktop
krita_gif.desktop
krita_heif.desktop
krita_heightmap.desktop
krita_jp2.desktop
krita_jpeg.desktop
krita_jxl.desktop
krita_kra.desktop
krita_krz.desktop
krita_ora.desktop
krita_pdf.desktop
krita_png.desktop
krita_psd.desktop
krita_qimageio.desktop
krita_spriter.desktop
krita_svg.desktop
krita_tga.desktop
krita_tiff.desktop
krita_webp.desktop
krita_xcf.desktop
org.kde.krita.desktop
```
They all `Exec=krita %F` but represent different content types.

### Expected behaviour

Krita package should generate only one application shortcut. (And not take over file formats by default?)

### Screenshots

In the `Open with...` dialog of Nautilus, I see Krita way too many times:

https://github.com/user-attachments/assets/128d6aea-211b-44e7-a8af-baab3efba4fd

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.55, NixOS, 25.11 (Xantusia), 25.11.20251028.e99366c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixos, nixos-23.11-23.11"`
 - nixpkgs: `/nix/store/a2awwif8wvk1jcgjqk104025g6lzr1jd-source`
```
### Notify maintainers

@abbradar @sifmelcara @nek0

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
GitHub: https://github.com/NixOS/nixpkgs/issues/461381
