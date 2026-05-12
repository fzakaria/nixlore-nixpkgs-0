From: "RichardJActon" <RichardJActon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: quarto: exception when building with syntax highlighting
Date: Tue, 12 May 2026 16:47:28 +0000
Message-ID: <519484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/519484
X-GitHub-Login: RichardJActon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building a file with a format that sets syntax highlighting produces this error:

example file test-syntax.qmd 

```
---
title: "test"
format: 
  revealjs
---

# test

```

render:

```
quarto render test-syntax.qmd 
```

```
pandoc 
  to: revealjs
  output-file: test-syntax.html
  standalone: true
  wrap: none
  default-image-extension: png
  html-math-method:
    method: mathjax
    url: >-
      https://cdn.jsdelivr.net/npm/mathjax@2.7.9/MathJax.js?config=TeX-AMS_HTML-full
  slide-level: 2
  variables: {}
  
metadata
  link-citations: true
  width: 1050
  height: 700
  margin: 0.1
  center: false
  navigationMode: linear
  controlsLayout: edges
  controlsTutorial: false
  hash: true
  history: true
  hashOneBasedIndex: false
  fragmentInURL: false
  transition: none
  backgroundTransition: none
  pdfSeparateFragments: false
  lang: en
  auto-stretch: true
  engines:
    - path: /nix/store/22i2s6g9f3qbvngkb4x1mga3zj0myy1y-quarto-1.9.37/share/extension-subtrees/julia-engine/_extensions/julia-engine/julia-engine.js
  title: test
  
Aeson exception:
Error in $: Unknown option "syntax-highlighting"
WARN: Error encountered when rendering files

```

Aeson is a Haskell package so I suspected a pandoc issue and indeed looks like there has been an API change https://github.com/jgm/pandoc/commit/e0acb24528cbf409ae5723e537acb0c2ed4e2d91 renaming the option `highlight-style` to `syntax-highlighting` so I think that there may be a pandoc / quarto version mismatch where quarto is calling pandoc with a deprecated option. So I would assume pandoc version bump should fix this.

This did throw an error in the CI: https://github.com/NixOS/nixpkgs/runs/70902484334 in the PR to upgrade from 1.8.26 to 1.9.27 https://github.com/NixOS/nixpkgs/pull/480694 but this seems to have resulted in a warning not a fail that blocked merging. It might be a good idea to change this so `quarto check` needs to exit cleanly for the CI to pass if the maintainers @minijackson & @mrtarantoga concur. Apologies @SuperSandro2000 I didn't spot this when I bumped the PR to get that update merged.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/519484
