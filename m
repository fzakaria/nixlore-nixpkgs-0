From: "SeagullJiangnan" <SeagullJiangnan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: texlivePackages.tree-dvips:broken derivation, missing 'out' directory structure for texlive.combine
Date: Mon, 29 Dec 2025 08:05:20 +0000
Message-ID: <474987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/474987
X-GitHub-Login: SeagullJiangnan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

It seems that `texlive.pkgs.tree-dvips` has a non-standard directory structure or output schema that prevents it from being correctly included in a `texlive.combine` (or `texlive.withPackages`) environment.

When trying to include `tree-dvips` in a user profile, `kpsewhich` cannot find `lingmacros.sty`.

### Steps to reproduce

1. Build the package output:
   ```bash
   nix build nixpkgs#texlive.pkgs.tree-dvips
   ```
   **Result:** `error: derivation '/nix/store/xxx...-tree-dvips-.91.drv' does not have output 'out'`

   However, the content actually exists in the `tex` output:
   ```bash
   nix build nixpkgs#texlive.pkgs.tree-dvips^tex --print-out-paths
   # Result: /nix/store/xxx...-tree-dvips-.91-tex
   ```

2. Inspect the content of the `tex` output:
   ```bash
    ls -R /nix/store/xxx...-tree-dvips-.91-tex
    /nix/store/xxx...-tree-dvips-.91-tex:
    dvips  tex
    
    /nix/store/xxx...-tree-dvips-.91-tex/dvips:
    tree-dvips
    
    /nix/store/xxx...-tree-dvips-.91-tex/dvips/tree-dvips:
    tree-dvips91.pro
    
    /nix/store/xxx...-tree-dvips-.91-tex/tex:
    latex
    
    /nix/store/xxx...-tree-dvips-.91-tex/tex/latex:
    tree-dvips
    
    /nix/store/xxx...-tree-dvips-.91-tex/tex/latex/tree-dvips:
    lingmacros.sty  tree-dvips.sty

   ```
   It contains the correct structure: `/tex/latex/tree-dvips/lingmacros.sty`.

### Expected behaviour

`texlive.pkgs.tree-dvips` should have a standard `out` or `run` output that `texlive.combine` can automatically process without manual overrides.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

`x86_64-linux`

### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/474987
