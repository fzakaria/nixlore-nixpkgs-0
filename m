From: "novahahn" <novahahn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: texlivePackages.charter: should depend on texlivePackages.fontaxes
Date: Sun, 25 Oct 2026 16:15:36 +0000
Message-ID: <578876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/578876
X-GitHub-Login: novahahn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

`XCharter.sty` depends on `fontaxes.sty`, but the Nix dependencies don't reflect that.

### Steps to reproduce

1. Put the provided `flake.nix` into a directory
2. Add the following file as `example.tex`:
````tex
\documentclass{article}
\usepackage{XCharter}

\begin{document}
	X
\end{document}
````
3. Run `nix shell --command pdflatex example`

### Minimal reproducer
```nix
{
  inputs.nixpkgs.url = "github:NixOS/nixpkgs/1f607aa79b6356ed45d3cd3c8079c196e79efa2c";

  outputs =
    { nixpkgs, ... }:
    let
      system = "x86_64-linux";
      pkgs = nixpkgs.legacyPackages.${system};
    in
      {
        packages.${system}.default = (pkgs.texliveMedium.withPackages (ps: [
          ps.xcharter
          # ps.fontaxes
        ]));
      };
}
```
### Expected behaviour

`pdflatex` compiles `example.tex` succesfully

### Screenshots

_No response_

### Relevant log output
```console
This is pdfTeX, Version 3.141592653-2.6-1.40.27 (TeX Live 2025/nixos.org) (preloaded format=pdflatex)
 restricted \write18 enabled.
entering extended mode
(./example.tex
LaTeX2e <2025-11-01>
L3 programming layer <2026-01-19>

(/nix/store/6q4p083pr1ix8ms2ljq0wwqr75bh07pv-texlive-2025-r78234-final-env-texm
fdist/tex/latex/base/article.cls
Document Class: article 2025/01/22 v1.4n Standard LaTeX document class

(/nix/store/6q4p083pr1ix8ms2ljq0wwqr75bh07pv-texlive-2025-r78234-final-env-texm
fdist/tex/latex/base/size10.clo))
(/nix/store/6q4p083pr1ix8ms2ljq0wwqr75bh07pv-texlive-2025-r78234-final-env-texm
fdist/tex/latex/xcharter/XCharter.sty
`XCharter' v1.25, 2023/07/21 Text macros for XCharter, an extension of Charter 
(msharpe)
(/nix/store/6q4p083pr1ix8ms2ljq0wwqr75bh07pv-texlive-2025-r78234-final-env-texm
fdist/tex/generic/iftex/iftex.sty)
(/nix/store/6q4p083pr1ix8ms2ljq0wwqr75bh07pv-texlive-2025-r78234-final-env-texm
fdist/tex/latex/xkeyval/xkeyval.sty
(/nix/store/6q4p083pr1ix8ms2ljq0wwqr75bh07pv-texlive-2025-r78234-final-env-texm
fdist/tex/generic/xkeyval/xkeyval.tex
(/nix/store/6q4p083pr1ix8ms2ljq0wwqr75bh07pv-texlive-2025-r78234-final-env-texm
fdist/tex/generic/xkeyval/xkvutils.tex
(/nix/store/6q4p083pr1ix8ms2ljq0wwqr75bh07pv-texlive-2025-r78234-final-env-texm
fdist/tex/generic/xkeyval/keyval.tex))))
(/nix/store/6q4p083pr1ix8ms2ljq0wwqr75bh07pv-texlive-2025-r78234-final-env-texm
fdist/tex/latex/etoolbox/etoolbox.sty)
(/nix/store/6q4p083pr1ix8ms2ljq0wwqr75bh07pv-texlive-2025-r78234-final-env-texm
fdist/tex/latex/base/textcomp.sty)
(/nix/store/6q4p083pr1ix8ms2ljq0wwqr75bh07pv-texlive-2025-r78234-final-env-texm
fdist/tex/generic/xstring/xstring.sty
(/nix/store/6q4p083pr1ix8ms2ljq0wwqr75bh07pv-texlive-2025-r78234-final-env-texm
fdist/tex/generic/xstring/xstring.tex))
(/nix/store/6q4p083pr1ix8ms2ljq0wwqr75bh07pv-texlive-2025-r78234-final-env-texm
fdist/tex/latex/base/ifthen.sty)
(/nix/store/6q4p083pr1ix8ms2ljq0wwqr75bh07pv-texlive-2025-r78234-final-env-texm
fdist/tex/latex/carlisle/scalefnt.sty)
(/nix/store/6q4p083pr1ix8ms2ljq0wwqr75bh07pv-texlive-2025-r78234-final-env-texm
fdist/tex/latex/base/fontenc.sty)

! LaTeX Error: File `fontaxes.sty' not found.

Type X to quit or <RETURN> to proceed,
or enter new name. (Default extension: sty)

Enter file name:
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.2.10, NixOS, 26.05 (Yarara), 26.05.20261021.da6dc0e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.9`
 - channels(root): `"nixos-26.05, nixos-hardware, nixos-unstable"`
 - nixpkgs: `/nix/store/640irzgl08asrnjly4dspdbx8lz3cvqr-source`

### Notify maintainers

@xworld21

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/578876
