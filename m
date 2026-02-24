From: "neonvoidx" <neonvoidx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: jetbrains-mono: Failure on dependency with python313Packages.picosvg
Date: Tue, 24 Feb 2026 14:21:00 +0000
Message-ID: <493679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/493679
X-GitHub-Login: neonvoidx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

picosvg 0.22.3 fails 5 tests in tests/svg_test.py::test_topicosvg during build. The failures are all in SVG path coordinate precision — the actual output differs from the expected (hardcoded) test fixtures by tiny amounts in floating-point values, e.g.:

   - 103.776 vs 103.777
   - Q11,2.546
    7.362,2.502 vs Q11,3.239 10.024,2.914 Q8.91,2.543 7.361,2.504

  Failing tests:

   FAILED tests/svg_test.py::test_topicosvg[stroke-capjoinmiterlimit-before.svg-...]
   FAILED tests/svg_test.py::test_topicosvg[stroke-circle-dasharray-before.svg-...]
   FAILED tests/svg_test.py::test_topicosvg[arcs-before.svg-arcs-nano.svg]
   FAILED tests/svg_test.py::test_topicosvg[clipped-strokes-before.svg-...]
   FAILED tests/svg_test.py::test_topicosvg[pathops-tricky-path-before.svg-...]

### Steps to reproduce

Update flake to latest version of jetbrain-mono
Will fail build from the above dependency

### Expected behaviour

Should build

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

- system: `"x86_64-linux"`
 - host os: `Linux 6.19.2-cachyos, NixOS, 26.05 (Yarara), 26.05.20260217.0182a36`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - nixpkgs: `/nix/store/dx2qikyb4dyb6hbdfywbmsyla0z5a1h3-source`

### Notify maintainers

@999eagle  for picosvg
@vinnymeller for jetbrains-mono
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
GitHub: https://github.com/NixOS/nixpkgs/issues/493679
