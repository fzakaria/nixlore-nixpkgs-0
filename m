From: "Traktores" <Traktores@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/fonts: Firefox uses three different fonts when system-ui is used in font-family
Date: Sun, 14 Jun 2026 15:09:16 +0000
Message-ID: <531683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/531683
X-GitHub-Login: Traktores
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

The bug is a bit similar to https://bugzilla.mozilla.org/show_bug.cgi?id=1614628 in that using system-ui as font will lead to Firefox rendering with three different fonts.

Related system-ui output:
```
[nix-shell:/etc/fonts]$ rg -C10 -L 'Noto Sans UI'
conf.d/45-latin.conf
283--->
284-    <alias>
285-            <family>Adwaita Sans</family>
286-            <default><family>system-ui</family></default>
287-    </alias>
288-    <alias>
289-            <family>Cantarell</family>
290-            <default><family>system-ui</family></default>
291-    </alias>
292-    <alias>
293:            <family>Noto Sans UI</family>
294-            <default><family>system-ui</family></default>
295-    </alias>
296-    <alias>
297-            <family>Segoe UI</family>
298-            <default><family>system-ui</family></default>
299-    </alias>
300-    <alias>
301-            <family>Segoe UI Historic</family>
302-            <default><family>system-ui</family></default>
303-    </alias>

conf.d/60-latin.conf
72-             </prefer>
73-     </alias>
74-<!--
75-  system-ui
76--->
77-     <alias>
78-             <family>system-ui</family>
79-             <prefer>
80-                     <family>Adwaita Sans</family>
81-                     <family>Cantarell</family>
82:                     <family>Noto Sans UI</family>
83-                     <family>Segoe UI</family>
84-                     <family>Segoe UI Historic</family>
85-                     <family>Segoe UI Symbol</family>
86-             </prefer>
87-     </alias>
88-
89-</fontconfig>
```
Interestingly, the same three fonts that are shown for Noto Sans UI first are used:
```
$ fc-match -s 'Noto Sans UI' | head -n5
NotoSans.ttf: "Noto Sans" "Regular"
NotoSansArabicUI.ttf: "Noto Sans Arabic UI" "Regular"
NotoSansKannada-UI-VF.ttf: "Noto Sans Kannada UI" "Regular"
NotoSansCJK-VF.otf.ttc: "Noto Sans CJK SC" "Regular"
DejaVuSans.ttf: "DejaVu Sans" "Book"
```
In general, it seems like Noto Sans UI is never really defined, as the normal family name for Noto Sans is just Noto Sans. Adding this as ~/.config/fontconfig/fonts.conf
```xml
<?xml version="1.0"?>
<!DOCTYPE fontconfig SYSTEM "fonts.dtd">
<fontconfig>

  <!-- Redirect Noto Sans UI to Noto Sans -->
  <match target="pattern">
    <test qual="any" name="family">
      <string>Noto Sans UI</string>
    </test>
    <edit name="family" mode="assign" binding="strong">
      <string>Noto Sans</string>
    </edit>
  </match>

  <!-- Make system-ui deterministic -->
  <alias>
    <family>system-ui</family>
    <prefer>
      <family>Noto Sans</family>
    </prefer>
  </alias>

</fontconfig>
```
fixes the issue for me, I think the "Make system-ui deterministic" was the game changer which made Firefox render correctly. (I had to do `fc-cache -rv` and restart Firefox before for the changes to apply).

My NixOS font configuration:
```
          fonts = {
            fontDir.enable = true;
            enableDefaultPackages = false;
            packages = with pkgs; [
              noto-fonts
              noto-fonts-cjk-sans
              noto-fonts-cjk-serif
              hack-font
              twitter-color-emoji
            ];
            fontconfig = {
              enable = true;
              cache32Bit = true;
              antialias = true;
              hinting = {
                enable = true;
                style = "slight";
              };
              subpixel = {
                rgba = "rgb";
                lcdfilter = "default";
              };
              useEmbeddedBitmaps = false;
              defaultFonts = pkgs.lib.mkForce {
                serif = [
                  "Noto Serif"
                  "Noto Serif CJK SC"
                ];
                sansSerif = [
                  "Noto Sans"
                  "Noto Sans CJK SC"
                ];
                monospace = [ "Hack" ];
                emoji = [ "Twitter Color Emoji" ];
              };
            };
          };
```
### Steps to reproduce

Test page:
```html
<!DOCTYPE html>
<html>
  <head>
    <meta charset="utf-8">
    <title></title>
    <style>
    * {
    font-family: "system-ui", "sans-serif";
    }
    </style>
  </head>
  <body>
    <header></header>
    <main>Test/abc a</main>
    <footer></footer>
  </body>
</html>
```
### Expected behaviour

Firefox renders the text with just one font, Noto Sans.

### Screenshots

Upload failed on GitHub, so here an Imgur link:
https://imgur.com/a/KiRRriS

It shows Noto Sans Kannada UI is used for the slash and Noto Sans Arabic UI for the space. Noto Sans for the rest.

### Relevant log output
```console

```
### Additional context
```
$ firefox -V
Mozilla Firefox 151.0.4
```
I also tried Firefox ESR 140, but same issue there.

Also, Chromium and other applications like pango-view aren't affected. Only noticed this issue in Firefox. Still quite bothersome.

### System metadata

nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.35, NixOS, 26.05 (Yarara), 26.05.20260611.a037402`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - nixpkgs: `/nix/store/9figz32vbiblaw5x3li1hc8q9qwlwf27-source`

### Notify maintainers

No maintainer metadata found?

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/531683
