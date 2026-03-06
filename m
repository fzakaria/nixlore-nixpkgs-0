From: "morphismz" <morphismz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: dejavu-fonts: package does not install TeX Gyre DejaVu Math
Date: Fri, 06 Mar 2026 21:36:50 +0000
Message-ID: <497364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/497364
X-GitHub-Login: morphismz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

The [dejavu_fonts](https://mynixos.com/nixpkgs/package/dejavu_fonts) package claims to install the font "TeX Gyre DejaVu Math". But, as far as I have been able to tell, the package does not actually inclue the "TeX Gyre DejaVu Math" font. 

### Steps to reproduce

Add dejavu_fonts to a nix flake and try using it in a project. For example, I have a typst project with the flake:

```
      packages.${packageName} = pkgs.buildTypstDocument {
        
...
        fonts = [
          pkgs.dejavu_fonts
        ];
      };
```

. In the typst file, I have

```
text(18pt, rgb("#5502a8"), font: "TeX Gyre DejaVu Math")[#name]
```
. I get the error

```
warning: unknown font family: tex gyre dejavu math
```

. However, if I replace "TeX Gyre DejaVu Math" with "DejaVu Sans Mono", everything complies fine.

### Expected behaviour

dejavu_fonts should install the TeX Gyre DejaVu Math font, as claimed.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.2, NixOS, 25.11 (Xantusia), 25.11.20260102.64049ca`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/llpp2pmwcm81h1j45bw4mz9ifxgfxmzj-source`

### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/497364
