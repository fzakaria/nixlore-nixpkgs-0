From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: libreoffice-{fresh,still}
Date: Wed, 05 Nov 2025 00:00:37 +0000
Message-ID: <458656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/458656
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

`nix-build -A libreoffice`

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/312623684

### Relevant log output
```console
There's more than this, but this is an error I also reproduced locally:


/build/libreoffice-25.2.6.2/test/source/xmltesttools.cxx:168:(anonymous namespace)::TestTdf162314::TestBody
equality assertion failed
- Expected: Aa aa aaaa ﷽ 
- Actual  : Aa aa aaaa 
- In <>, attribute 'portion' of '/root/page/body/txt/SwParaPortion/SwLineLayout[1]' incorrect value.
```
### Additional context

I suspect this is related to https://github.com/NixOS/nixpkgs/pull/457729 : we're missing an Arabic glyph and
```
$ diff -r noto-fonts-new noto-fonts-old
Only in noto-fonts-old/share/fonts/noto: NotoKufiArabic-Black.otf
Only in noto-fonts-old/share/fonts/noto: NotoKufiArabic-Bold.otf
Only in noto-fonts-old/share/fonts/noto: NotoKufiArabic-ExtraBold.otf
Only in noto-fonts-old/share/fonts/noto: NotoKufiArabic-ExtraLight.otf
Only in noto-fonts-old/share/fonts/noto: NotoKufiArabic-Light.otf
Only in noto-fonts-old/share/fonts/noto: NotoKufiArabic-Medium.otf
Only in noto-fonts-old/share/fonts/noto: NotoKufiArabic-Regular.otf
Only in noto-fonts-old/share/fonts/noto: NotoKufiArabic-SemiBold.otf
Only in noto-fonts-old/share/fonts/noto: NotoKufiArabic-Thin.otf
Only in noto-fonts-new/share/fonts/noto: 'NotoKufiArabic[wght].ttf'
Binary files 'noto-fonts-new/share/fonts/noto/NotoNaskhArabic[wght].ttf' and 'noto-fonts-old/share/fonts/noto/NotoNaskhArabic[wght].ttf' differ
Binary files 'noto-fonts-new/share/fonts/noto/NotoSansArabic[wdth,wght].ttf' and 'noto-fonts-old/share/fonts/noto/NotoSansArabic[wdth,wght].ttf' differ
Binary files 'noto-fonts-new/share/fonts/noto/NotoSansSinhala[wdth,wght].ttf' and 'noto-fonts-old/share/fonts/noto/NotoSansSinhala[wdth,wght].ttf' differ
Binary files 'noto-fonts-new/share/fonts/noto/NotoSansSyriacWestern[wght].ttf' and 'noto-fonts-old/share/fonts/noto/NotoSansSyriacWestern[wght].ttf' differ
Only in noto-fonts-new/share/fonts/noto: NotoSerifHentaigana-Black.otf
Only in noto-fonts-new/share/fonts/noto: NotoSerifHentaigana-Bold.otf
Only in noto-fonts-new/share/fonts/noto: NotoSerifHentaigana-ExtraLight.otf
Only in noto-fonts-new/share/fonts/noto: NotoSerifHentaigana-Light.otf
Only in noto-fonts-new/share/fonts/noto: NotoSerifHentaigana-Medium.otf
Only in noto-fonts-new/share/fonts/noto: NotoSerifHentaigana-Regular.otf
Only in noto-fonts-new/share/fonts/noto: NotoSerifHentaigana-SemiBold.otf
Only in noto-fonts-new/share/fonts/noto: NotoSerifTodhri-Regular.otf
```
In the 3rd party deps we do download a bunch of Noto font zips, would it be a good idea to use those, at least for testing?

Alternatively, a bunch of similar tests ("// fails due to missing font: Noto Sans Hebrew") are basically disabled in the `skip-broken-tests*patch` files, so we can probably disable the tests that use the newly missing stuff as well.

### System metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.7, NixOS, 25.11 (Xantusia), 25.11.20251103.69981fe`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(frijters): `""`
 - channels(root): `""`
 - nixpkgs: `/nix/store/jmlsm43az2kajp4p3jcnws6fbs4rh5l1-source`
```
### Notify maintainers

@7c6f434c

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/458656
