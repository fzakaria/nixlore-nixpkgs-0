From: "mcsimw" <mcsimw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/fonts: Bitmap fonts are filtered by fontconfig
Date: Tue, 07 Oct 2025 21:23:11 +0000
Message-ID: <449657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/449657
X-GitHub-Login: mcsimw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

I have two bitmap fonts installed, and they don't show up anymore after recently updating nixpkgs revision in my system.

I opened foot and it uses fallback fonts instead of my beautful  Spleen font

`fc-list` no longer sees any bitmap fonts

I noticed a new file in listed in /etc/fonts/conf.d that was not there before
```bash
[mcsimw@eldritch:~]$ ls -a /etc/fonts/conf.d/
.                           11-lcdfilter-none.conf     50-user.conf                 65-nonlatin.conf
..                          20-unhint-small-vera.conf  51-local.conf                69-unifont.conf
00-nixos-cache.conf         30-metric-aliases.conf     52-nixos-default-fonts.conf  70-no-bitmaps-except-emoji.conf
10-hinting-none.conf        40-nonlatin.conf           53-nixos-reject-type1.conf   80-delicious.conf
10-nixos-rendering.conf     45-generic.conf            53-no-bitmaps.conf           90-synthetic.conf
10-no-antialias.conf        45-latin.conf              60-generic.conf
10-scale-bitmap-fonts.conf  48-spacing.conf            60-latin.conf
10-sub-pixel-none.conf      49-sansserif.conf          65-fonts-persian.conf
```
`70-no-bitmaps-except-emoji.conf` this may be the cause of this issue
```xml
<?xml version="1.0"?>
<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
<fontconfig>
  <description>Reject bitmap fonts except bitmap emoji fonts</description>
  <!-- Reject bitmap fonts -->
  <selectfont>
    <rejectfont>
      <pattern>
        <patelt name="outline"><bool>false</bool></patelt>
        <patelt name="scalable"><bool>false</bool></patelt>
      </pattern>
    </rejectfont>
  </selectfont>
</fontconfig>
```
### Steps to reproduce
```nix
{ pkgs, lib, ... }:

{
  fonts = {
    enableDefaultPackages = lib.mkForce false;
    fontconfig = {
      useEmbeddedBitmaps = true;
      allowBitmaps = lib.mkForce true;
      antialias = false;
      hinting = {
        enable = false;
        style = "none";
      };
      subpixel = {
        lcdfilter = "none";
        rgba = "none";
      };
      defaultFonts = {
        serif = [
          "Fraunces"
          "Noto Sans Symbols"
          "Symbols Nerd Font"
        ];
        sansSerif = [
          "Inter Variable"
          "Noto Sans Symbols"
          "Symbols Nerd Font"
        ];
        monospace = [
          "Cascadia Code"
          "Noto Sans Symbols"
          "Symbols Nerd Font Mono"
        ];
        emoji = [ "Noto Color Emoji" ];
      };
    };
    packages = with pkgs; [
      spleen
      terminus_font
      nerd-fonts.symbols-only
      inter
      fraunces
      (cascadia-code.override { useVariableFont = true; })
      corefonts
      vista-fonts
      vista-fonts-cht
      vista-fonts-chs
      noto-fonts
      noto-fonts-color-emoji
      noto-fonts-cjk-serif
      noto-fonts-cjk-sans
      noto-fonts-lgc-plus
    ];
  };
}
```
so this is an example config. I did double check with nix repl that allowBitmaps is indeed set to true.

Then typing `fc-list`, while grepping for the bitmap fonts shows the following

`
[mcsimw@eldritch:/mnt/nyx/infra]$ fc-list | grep -E 'Spleen|Terminus'
/nix/store/yalj0v9h5vxj0z9xl6b1rxblhhjgbwjk-spleen-2.1.0/share/fonts/misc/spleen-16x32.otf: Spleen 16x32:style=Medium
/nix/store/yalj0v9h5vxj0z9xl6b1rxblhhjgbwjk-spleen-2.1.0/share/fonts/misc/spleen-12x24.otf: Spleen 12x24:style=Medium
/nix/store/yalj0v9h5vxj0z9xl6b1rxblhhjgbwjk-spleen-2.1.0/share/fonts/misc/spleen-8x16.otf: Spleen 8x16:style=Medium
/nix/store/yalj0v9h5vxj0z9xl6b1rxblhhjgbwjk-spleen-2.1.0/share/fonts/misc/spleen-6x12.otf: Spleen 6x12:style=Medium
/nix/store/yalj0v9h5vxj0z9xl6b1rxblhhjgbwjk-spleen-2.1.0/share/fonts/misc/spleen-32x64.otf: Spleen 32x64:style=Medium
`

Spleen gets distributed in otf format and different bitmap formats, only otf is showing up.

terminus_font package is only distributed in bitmap formats, hence is not showing up at all.

### Expected behaviour

I excpect bitmap fonts to work!!!

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata
```
[mcsimw@eldritch:/mnt/nyx/infra]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.0, NixOS, 25.11 (Xantusia), 25.11.20251007.9312774`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/jbcmhzs2qlvhw85804k7p8d263aimfxv-source`
 ```
Yes I am on nixpkgs master branch right now, but this issue is also reproducible with the current nixos-unstable branch, I did test it.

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
GitHub: https://github.com/NixOS/nixpkgs/issues/449657
