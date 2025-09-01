From: "f0rdprefect" <f0rdprefect@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ptouch-driver: wrong values in generated PPDs
Date: Mon, 01 Sep 2025 18:40:07 +0000
Message-ID: <439287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/439287
X-GitHub-Login: f0rdprefect
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

Installing the `ptouch-driver` and configuring a QL-600 label printer results in erratic behavior. Comparing PPDs with the one from the AUR reveals wrong numbers in the nixpkgs version.
```
36,37c36,37
< *cupsFilter:	"application/vnd.cups-postscript 100 /nix/store/6d97givir01kary2shslkv6ndf63b6xd-cups-filters-2.0.1/lib/cups/filter/foomatic-rip"
< *cupsFilter:	"application/vnd.cups-pdf 0 /nix/store/6d97givir01kary2shslkv6ndf63b6xd-cups-filters-2.0.1/lib/cups/filter/foomatic-rip"
---
> *cupsFilter:	"application/vnd.cups-postscript 100 foomatic-rip"
> *cupsFilter:	"application/vnd.cups-pdf 0 foomatic-rip"
73c73
< *HWMargins: 4.32 8.40 -4.32 -8.4
---
> *HWMargins: 4.32 8.40 4.32 8.4
88,89c88,89
< *FoomaticRIPCommandLine: "/nix/store/agz5d9wwa5a54y9p4kvdhvzrwzhlabfi-ghostscript-with-X-10.05.1/bin/gs -q -dBATCH -dPARANOIDSAFER -dQUIET -dNOPA&&
< USE -sDEVICE=cups %A%Z -sOutputFile=- - | /nix/store/yg8b2n0l376j7rzwwypyjxzyxpbhcg35-ptouch-driver-1.7.1/lib/cups/filter/rastertoptch &apos;%B&apos;"
---
> *FoomaticRIPCommandLine: "gs -q -dBATCH -dPARANOIDSAFER -dQUIET -dNOPA&&
> USE -sDEVICE=cups %A%Z -sOutputFile=- - | rastertoptch &apos;%B&apos;"
137,152c137,152
< *ImageableArea 12mm/12mm (0.47"): "4.32 8.40 4.32 8.40"
< *ImageableArea 12mm-circular/12mm Circular (0.47"): "5.76 5.76 5.76 5.76"
< *ImageableArea 17x54mm/17mm x 54mm (0.66" x 2.1"): "4.32 8.40 4.32 8.40"
< *ImageableArea 17x87mm/17mm x 87mm (0.66" x 3.4"): "4.32 8.40 4.32 8.40"
< *ImageableArea 23x23mm/23mm x 23mm (0.9"x0.9"): "4.32 8.40 4.32 8.40"
< *ImageableArea 24mm-circular/24mm Circular (0.94"): "5.76 5.76 5.76 5.76"
< *ImageableArea 29mm/29mm (1.1"): "4.32 8.40 4.32 8.40"
< *ImageableArea 29x90mm/29mm x 90mm (1.1" x 3.5"): "4.32 8.40 4.32 8.40"
< *ImageableArea 38mm/38mm (1.4"): "4.32 8.40 4.32 8.40"
< *ImageableArea 38x90mm/38mm x 90mm (1.4" x 3.5"): "4.32 8.40 4.32 8.40"
< *ImageableArea 50mm/50mm (1.9"): "4.32 8.40 4.32 8.40"
< *ImageableArea 54mm/54mm (2.1"): "5.76 8.40 5.76 8.40"
< *ImageableArea 58mm-circular/58mm Circular (2.2", CD/DVD): "8.40 8.40 8.40 8.40"
< *ImageableArea 62mm/62mm (2.4"): "4.32 8.40 4.32 8.40"
< *ImageableArea 62x29mm/62mm x 29mm (2.3" x 1.1"): "4.32 8.40 4.32 8.40"
< *ImageableArea 62x100mm/62mm x 100mm (2.3" x 3.9"): "4.32 8.40 4.32 8.40"
---
> *ImageableArea 12mm/12mm (0.47"): "4.32 8.40 29.68 275.60"
> *ImageableArea 12mm-circular/12mm Circular (0.47"): "5.76 5.76 28.24 28.24"
> *ImageableArea 17x54mm/17mm x 54mm (0.66" x 2.1"): "4.32 8.40 43.68 144.60"
> *ImageableArea 17x87mm/17mm x 87mm (0.66" x 3.4"): "4.32 8.40 43.68 237.60"
> *ImageableArea 23x23mm/23mm x 23mm (0.9"x0.9"): "4.32 8.40 60.68 56.60"
> *ImageableArea 24mm-circular/24mm Circular (0.94"): "5.76 5.76 62.24 62.24"
> *ImageableArea 29mm/29mm (1.1"): "4.32 8.40 77.68 275.60"
> *ImageableArea 29x90mm/29mm x 90mm (1.1" x 3.5"): "4.32 8.40 77.68 246.60"
> *ImageableArea 38mm/38mm (1.4"): "4.32 8.40 103.68 275.60"
> *ImageableArea 38x90mm/38mm x 90mm (1.4" x 3.5"): "4.32 8.40 103.68 246.60"
> *ImageableArea 50mm/50mm (1.9"): "4.32 8.40 137.68 275.60"
> *ImageableArea 54mm/54mm (2.1"): "5.76 8.40 147.24 275.60"
> *ImageableArea 58mm-circular/58mm Circular (2.2", CD/DVD): "8.40 8.40 156.60 156.60"
> *ImageableArea 62mm/62mm (2.4"): "4.32 8.40 171.68 275.60"
> *ImageableArea 62x29mm/62mm x 29mm (2.3" x 1.1"): "4.32 8.40 171.68 73.60"
> *ImageableArea 62x100mm/62mm x 100mm (2.3" x 3.9"): "4.32 8.40 171.68 274.60"
222c222
< *DefaultAutoCut: Unknown
---
> *DefaultAutoCut: True

```Taking the `HWMargins`, `ImageableArea` and `DefaultAutoCut` from Arch'  PPD gave me a working printer. The PKGBUILD uses a tar.gz release of the same repo, where nixpkgs uses the nominal same released version and fetchFromGitHub.

I am not sure if this also explains https://github.com/philpem/printer-driver-ptouch/issues/36 but it could be related

### Steps to reproduce

build the package, look into the generated PPDs find the odd numbers, especially the negative HWMargins stroke my eyes

### Expected behaviour

PPDs should have similar / same values as those created from the AUR package

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.15.7-zen1, NixOS, 25.11 (Xantusia), 25.11.20250728.dc96378`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - nixpkgs: `/nix/store/fy1zkcaf993w05ylfqx93b27am49i27b-source`

### Notify maintainers

@sascha8a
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
GitHub: https://github.com/NixOS/nixpkgs/issues/439287
