From: "Nicothekiller" <Nicothekiller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/flatpak: fontconfig remap uses /run/current-system/... instead of /usr/share/fonts
Date: Sat, 06 Jun 2026 16:10:22 +0000
Message-ID: <528859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/528859
X-GitHub-Login: Nicothekiller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

Flatpaks have issues with fonts. This is a known issue that's stated in the wiki (https://wiki.nixos.org/wiki/Fonts#Flatpak_applications_can't_find_system_fonts). There was a PR to fix this (#262462), but some people have still reported issues (#345517).

After some investigation, it seems that the file `pkgs/by-name/fl/flatpak/fix-fonts-icons.patch` has a one line issue. The patch adds NixOS support to flatpak's add_font_path_args() in common/flatpak-run.c. When /usr/share/fonts doesn't exist on the host (NixOS), it falls back to /run/current-system/sw/share/X11/fonts, bind-mounts it as /run/host/fonts, and generates a fontconfig <remap-dir> directive so sandboxed apps find the fonts.

The bug seems to be that the <remap-dir> source path is wrong.

The NixOS branch generates:
```xml
<remap-dir as-path="/run/host/fonts">/run/current-system/sw/share/X11/fonts</remap-dir>
```
This tells fontconfig "when a fontconfig config file references /run/current-system/sw/share/X11/fonts, redirect to /run/host/fonts." But the sandbox's fontconfig config comes from the flatpak runtime, not the host. The runtime's /etc/fonts/fonts.conf contains standard FHS paths:
```xml
<dir>/usr/share/fonts</dir>
<dir>/usr/local/share/fonts</dir>
<dir prefix="xdg">fonts</dir>
```
It never references /run/current-system/sw/share/X11/fonts. So the remap never activates on paths fontconfig actually looks for. This means that apps like the spotify flatpak are broken and cant display CJK fonts.

The fix is changing the remap source path to /usr/share/fonts:
```xml
<remap-dir as-path="/run/host/fonts">/usr/share/fonts</remap-dir>
```
This works because when the fontDir and flatpak option are enabled, fonts are bind mounted to /run/host/fonts within the container.

The fix should be changing line 69 from `"/run/current-system/sw/share/X11/fonts");` to `"/usr/share/fonts");`

### Steps to reproduce

1) Install CJK fonts (e.g., noto-fonts-cjk-sans / noto-fonts-cjk-serif) via fonts.packages on NixOS
2) set fonts.fontDir.enable = true and services.flatpak.enable = true.
3) Launch a flatpak app (e.g., Spotify). fc-list :lang=ja (flatpak run --command=bash com.spotify.Client -c "fc-list :lang=ja") inside the sandbox doesn't return the installed CJK fonts despite font files being readable at /run/host/fonts.

### Expected behaviour

The proper noto CJK fonts should have been listed, but they weren't despite being accessible at /run/host/fonts.

### Screenshots

Before fix (my system is on the left to show fonts working outside of the flatpak, spotify on the right to show fonts missing):

https://github.com/user-attachments/assets/e5e0731b-753e-4dd3-88d7-4a3664d4b12f

After the fix (using an overlay on flatpak):

https://github.com/user-attachments/assets/21653989-bbfa-4b3c-89e1-e16def4af562

### Relevant log output
```console
# before fix
flatpak run --command=bash com.spotify.Client -c "fc-list :lang=ja"
/run/host/fonts/unifont.otf: Unifont:style=Regular

# after fix
flatpak run --command=bash com.spotify.Client -c "fc-list :lang=ja"
/run/host/fonts/NotoSansMonoCJK-VF.otf.ttc: Noto Sans Mono CJK SC:style=Medium
/run/host/fonts/NotoSansMonoCJK-VF.otf.ttc: Noto Sans Mono CJK TC:style=Medium
/run/host/fonts/NotoSansMonoCJK-VF.otf.ttc: Noto Sans Mono CJK JP:style=Medium
/run/host/fonts/NotoSansMonoCJK-VF.otf.ttc: Noto Sans Mono CJK KR:style=Medium
/run/host/fonts/NotoSansMonoCJK-VF.otf.ttc: Noto Sans Mono CJK HK:style=Medium
/run/host/fonts/NotoSansMonoCJK-VF.otf.ttc: Noto Sans Mono CJK JP
/run/host/fonts/NotoSansMonoCJK-VF.otf.ttc: Noto Sans Mono CJK HK
/run/host/fonts/NotoSansMonoCJK-VF.otf.ttc: Noto Sans Mono CJK KR
/run/host/fonts/NotoSerifCJK-VF.otf.ttc: Noto Serif CJK SC:style=Black
/run/host/fonts/NotoSansMonoCJK-VF.otf.ttc: Noto Sans Mono CJK SC
/run/host/fonts/NotoSansMonoCJK-VF.otf.ttc: Noto Sans Mono CJK TC
/run/host/fonts/NotoSansCJK-VF.otf.ttc: Noto Sans CJK SC:style=DemiLight
/run/host/fonts/NotoSansCJK-VF.otf.ttc: Noto Sans CJK TC:style=DemiLight
/run/host/fonts/NotoSerifCJK-VF.otf.ttc: Noto Serif CJK TC:style=Black
/run/host/fonts/NotoSerifCJK-VF.otf.ttc: Noto Serif CJK HK:style=Black
/run/host/fonts/NotoSerifCJK-VF.otf.ttc: Noto Serif CJK KR:style=Black
/run/host/fonts/NotoSerifCJK-VF.otf.ttc: Noto Serif CJK JP:style=Black
/run/host/fonts/NotoSerifCJK-VF.otf.ttc: Noto Serif CJK HK
/run/host/fonts/NotoSerifCJK-VF.otf.ttc: Noto Serif CJK KR
/run/host/fonts/NotoSerifCJK-VF.otf.ttc: Noto Serif CJK JP
/run/host/fonts/NotoSansCJK-VF.otf.ttc: Noto Sans CJK JP:style=DemiLight
/run/host/fonts/NotoSansCJK-VF.otf.ttc: Noto Sans CJK HK:style=DemiLight
/run/host/fonts/NotoSansCJK-VF.otf.ttc: Noto Sans CJK KR:style=DemiLight
/run/host/fonts/NotoSerifCJK-VF.otf.ttc: Noto Serif CJK SC
/run/host/fonts/NotoSerifCJK-VF.otf.ttc: Noto Serif CJK TC
/run/host/fonts/NotoSerifCJK-VF.otf.ttc: Noto Serif CJK SC:style=Bold
/run/host/fonts/NotoSansCJK-VF.otf.ttc: Noto Sans CJK SC:style=Light
/run/host/fonts/NotoSerifCJK-VF.otf.ttc: Noto Serif CJK TC:style=Bold
/run/host/fonts/NotoSansCJK-VF.otf.ttc: Noto Sans CJK TC:style=Light
/run/host/fonts/NotoSerifCJK-VF.otf.ttc: Noto Serif CJK KR:style=Bold
/run/host/fonts/NotoSerifCJK-VF.otf.ttc: Noto Serif CJK HK:style=Bold
/run/host/fonts/NotoSerifCJK-VF.otf.ttc: Noto Serif CJK JP:style=Bold
/run/host/fonts/NotoSansCJK-VF.otf.ttc: Noto Sans CJK JP:style=Light
/run/host/fonts/NotoSansCJK-VF.otf.ttc: Noto Sans CJK KR:style=Light
/run/host/fonts/NotoSansCJK-VF.otf.ttc: Noto Sans CJK HK:style=Light
/run/host/fonts/NotoSansMonoCJK-VF.otf.ttc: Noto Sans Mono CJK TC:style=Regular
/run/host/fonts/NotoSansMonoCJK-VF.otf.ttc: Noto Sans Mono CJK SC:style=Regular
/run/host/fonts/NotoSansMonoCJK-VF.otf.ttc: Noto Sans Mono CJK KR:style=Regular
/run/host/fonts/NotoSansMonoCJK-VF.otf.ttc: Noto Sans Mono CJK HK:style=Regular
/run/host/fonts/NotoSansMonoCJK-VF.otf.ttc: Noto Sans Mono CJK JP:style=Regular
/run/host/fonts/NotoSansCJK-VF.otf.ttc: Noto Sans CJK SC:style=Medium
/run/host/fonts/NotoSansCJK-VF.otf.ttc: Noto Sans CJK TC:style=Medium
/run/host/fonts/NotoSansCJK-VF.otf.ttc: Noto Sans CJK HK:style=Medium
/run/host/fonts/NotoSansCJK-VF.otf.ttc: Noto Sans CJK KR:style=Medium
/run/host/fonts/NotoSansCJK-VF.otf.ttc: Noto Sans CJK JP:style=Medium
/run/host/fonts/ipam.ttf: IPAMincho,IPA明朝:style=Regular
/run/host/fonts/NotoSansCJK-VF.otf.ttc: Noto Sans CJK SC:style=Bold
/run/host/fonts/NotoSansCJK-VF.otf.ttc: Noto Sans CJK TC:style=Bold
/run/host/fonts/ipag.ttf: IPAGothic,IPAゴシック:style=Regular
/run/host/fonts/NotoSansCJK-VF.otf.ttc: Noto Sans CJK HK:style=Bold
/run/host/fonts/NotoSansCJK-VF.otf.ttc: Noto Sans CJK KR:style=Bold
/run/host/fonts/NotoSansCJK-VF.otf.ttc: Noto Sans CJK JP:style=Bold
/run/host/fonts/NotoSerifCJK-VF.otf.ttc: Noto Serif CJK SC:style=Light
/run/host/fonts/NotoSerifCJK-VF.otf.ttc: Noto Serif CJK TC:style=Light
/run/host/fonts/unifont.otf: Unifont:style=Regular
/run/host/fonts/NotoSerifCJK-VF.otf.ttc: Noto Serif CJK JP:style=Light
/run/host/fonts/NotoSerifCJK-VF.otf.ttc: Noto Serif CJK HK:style=Light
/run/host/fonts/NotoSerifCJK-VF.otf.ttc: Noto Serif CJK KR:style=Light
/run/host/fonts/NotoSansMonoCJK-VF.otf.ttc: Noto Sans Mono CJK SC:style=Bold
/run/host/fonts/NotoSansMonoCJK-VF.otf.ttc: Noto Sans Mono CJK TC:style=Bold
/run/host/fonts/NotoSansMonoCJK-VF.otf.ttc: Noto Sans Mono CJK JP:style=Bold
/run/host/fonts/NotoSansMonoCJK-VF.otf.ttc: Noto Sans Mono CJK KR:style=Bold
/run/host/fonts/NotoSansMonoCJK-VF.otf.ttc: Noto Sans Mono CJK HK:style=Bold
/run/host/fonts/NotoSerifCJK-VF.otf.ttc: Noto Serif CJK SC:style=Medium
/run/host/fonts/NotoSerifCJK-VF.otf.ttc: Noto Serif CJK TC:style=Medium
/run/host/fonts/NotoSansCJK-VF.otf.ttc: Noto Sans CJK SC:style=Black
/run/host/fonts/NotoSansCJK-VF.otf.ttc: Noto Sans CJK TC:style=Black
/run/host/fonts/NotoSansCJK-VF.otf.ttc: Noto Sans CJK KR
/run/host/fonts/NotoSansCJK-VF.otf.ttc: Noto Sans CJK HK
/run/host/fonts/NotoSansCJK-VF.otf.ttc: Noto Sans CJK JP
/run/host/fonts/NotoSerifCJK-VF.otf.ttc: Noto Serif CJK TC:style=ExtraLight,Regular
/run/host/fonts/NotoSerifCJK-VF.otf.ttc: Noto Serif CJK KR:style=Medium
/run/host/fonts/NotoSerifCJK-VF.otf.ttc: Noto Serif CJK HK:style=Medium
/run/host/fonts/NotoSerifCJK-VF.otf.ttc: Noto Serif CJK SC:style=ExtraLight,Regular
/run/host/fonts/NotoSerifCJK-VF.otf.ttc: Noto Serif CJK JP:style=Medium
/run/host/fonts/NotoSansCJK-VF.otf.ttc: Noto Sans CJK KR:style=Black
/run/host/fonts/NotoSansCJK-VF.otf.ttc: Noto Sans CJK HK:style=Black
/run/host/fonts/NotoSansCJK-VF.otf.ttc: Noto Sans CJK JP:style=Black
/run/host/fonts/ipamp.ttf: IPAPMincho,IPA P明朝:style=Regular
/run/host/fonts/NotoSansCJK-VF.otf.ttc: Noto Sans CJK SC
/run/host/fonts/NotoSansCJK-VF.otf.ttc: Noto Sans CJK TC
/run/host/fonts/NotoSerifCJK-VF.otf.ttc: Noto Serif CJK HK:style=ExtraLight,Regular
/run/host/fonts/NotoSerifCJK-VF.otf.ttc: Noto Serif CJK KR:style=ExtraLight,Regular
/run/host/fonts/NotoSerifCJK-VF.otf.ttc: Noto Serif CJK JP:style=ExtraLight,Regular
/run/host/fonts/ipagp.ttf: IPAPGothic,IPA Pゴシック:style=Regular
/run/host/fonts/NotoSansCJK-VF.otf.ttc: Noto Sans CJK TC:style=Regular
/run/host/fonts/NotoSansCJK-VF.otf.ttc: Noto Sans CJK SC:style=Regular
/run/host/fonts/NotoSerifCJK-VF.otf.ttc: Noto Serif CJK TC:style=Regular
/run/host/fonts/NotoSerifCJK-VF.otf.ttc: Noto Serif CJK SC:style=Regular
/run/host/fonts/NotoSansCJK-VF.otf.ttc: Noto Sans CJK JP:style=Regular
/run/host/fonts/NotoSansCJK-VF.otf.ttc: Noto Sans CJK HK:style=Regular
/run/host/fonts/NotoSansCJK-VF.otf.ttc: Noto Sans CJK KR:style=Regular
/run/host/fonts/NotoSerifCJK-VF.otf.ttc: Noto Serif CJK JP:style=Regular
/run/host/fonts/NotoSerifCJK-VF.otf.ttc: Noto Serif CJK KR:style=Regular
/run/host/fonts/NotoSerifCJK-VF.otf.ttc: Noto Serif CJK HK:style=Regular
/run/host/fonts/NotoSansCJK-VF.otf.ttc: Noto Sans CJK JP:style=Thin,Regular
/run/host/fonts/NotoSansCJK-VF.otf.ttc: Noto Sans CJK HK:style=Thin,Regular
/run/host/fonts/NotoSansCJK-VF.otf.ttc: Noto Sans CJK KR:style=Thin,Regular
/run/host/fonts/NotoSansCJK-VF.otf.ttc: Noto Sans CJK SC:style=Thin,Regular
/run/host/fonts/NotoSerifCJK-VF.otf.ttc: Noto Serif CJK SC:style=SemiBold
/run/host/fonts/NotoSansCJK-VF.otf.ttc: Noto Sans CJK TC:style=Thin,Regular
/run/host/fonts/NotoSerifCJK-VF.otf.ttc: Noto Serif CJK TC:style=SemiBold
/run/host/fonts/NotoSerifCJK-VF.otf.ttc: Noto Serif CJK JP:style=SemiBold
/run/host/fonts/NotoSerifCJK-VF.otf.ttc: Noto Serif CJK KR:style=SemiBold
/run/host/fonts/NotoSerifCJK-VF.otf.ttc: Noto Serif CJK HK:style=SemiBold
```
### Additional context

1) English is not my first language, sorry if i missed anything
2) I'm not a nixos expert nor a flatpak expert
3) I used AI for investigation purposes. Since im not an expert, i couldn't have solved this on my own. However, i wrote this issue and ran the commands described entirely by hand. I'm willing to hear any constructive criticism to get the issue fixed.

### System metadata

nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.33, NixOS, 26.05 (Yarara), 26.05.20260528.ec942ba`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - nixpkgs: `/nix/store/lff22h6g4kvy848a7z8prfb0cgmy2hgy-source`

### Notify maintainers

@getchoo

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
GitHub: https://github.com/NixOS/nixpkgs/issues/528859
