From: "Gleydar" <Gleydar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: tectonic: Incompatible biber version
Date: Fri, 12 Jun 2026 13:22:14 +0000
Message-ID: <531032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/531032
X-GitHub-Login: Gleydar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

When using `tectonic` and the corresponding biber backend for biblatex, the versions of biber and biblatex don't match:
```
===============================================================================
INFO - This is Biber 2.17
INFO - Logfile is 'guidelines.blg'
INFO - Reading 'guidelines.bcf'
ERROR - Error: Found biblatex control file version 3.7, expected version 3.8.
This means that your biber (2.17) and biblatex (3.14) versions are incompatible.
See compat matrix in biblatex or biber PDF documentation.
INFO - ERRORS: 1
===============================================================================
```

### Steps to reproduce

Build a plain file with a biber backed citation:
```tex
\documentclass{article}
\usepackage[bibencoding=auto, backend=biber, sorting=ynt]{biblatex}

\begin{filecontents*}{\jobname.bib}
@article{article1,
  author    = {Author One},
  title     = {Title of the Article},
  journal   = {Journal Name},
  year      = {2022},
  pages     = {1-10},
}
\end{filecontents*}

\addbibresource{\jobname.bib}

\begin{document}
\cite{article1}
\printbibliography
\end{document}
```

### Expected behaviour

The file should compile successfully 

### Screenshots

_No response_

### Relevant log output

see above

### Additional context

According to the compatibility matrix I found at https://mirrors.rit.edu/CTAN/biblio/biber/base/documentation/biber.pdf, the biber version should be 2.14, instead of 2.17
### System metadata

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.26.1-microsoft-standard-WSL2, NixOS, 26.05 (Yarara), 26.05.20260608.bd0ff2d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - nixpkgs: `/nix/store/vlq3lnsh2xij0d9blab16pq0sr09z4nl-source`
```

### Notify maintainers


@doronbehar @bryango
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
GitHub: https://github.com/NixOS/nixpkgs/issues/531032
