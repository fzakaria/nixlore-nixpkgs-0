From: "otavio" <otavio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] asciidoctor-with-extensions: add 'prawn-gmagick' gem for WebP support
Date: Wed, 20 May 2026 21:59:19 +0000
Message-ID: <522397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522397
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

Add the [prawn-gmagick](https://rubygems.org/gems/prawn-gmagick) gem to `asciidoctor-with-extensions` so `asciidoctor-pdf` can embed image formats that Prawn's native code does not understand — most notably WebP.

Without prawn-gmagick, `asciidoctor-pdf` falls back to Prawn's built-in PNG and JPEG embedder; any other image format triggers the warning

```
asciidoctor: WARNING: could not embed image: foo.webp;
  image file is an unrecognised format;
  install prawn-gmagick gem to add support for WEBP image format
```

prawn-gmagick is a C extension that links against GraphicsMagick via `pkg-config`, so this PR also adds a small gem-config entry exposing `graphicsmagick` and `pkg-config` at build time. That entry is reusable by any future package depending on prawn-gmagick.

## Commits

- `ruby/gem-config: add prawn-gmagick` — registers the C-extension build deps.
- `asciidoctor-with-extensions`: add 'prawn-gmagick' gem — adds the gem to the bundle and refreshes `Gemfile.lock` + `gemset.nix` via `bundlerUpdateScript`.

## Testing

Built locally on x86_64-linux:

```
nix build -f. asciidoctor-with-extensions
result/bin/asciidoctor-pdf --version
# Asciidoctor PDF 2.3.24 using Asciidoctor 2.0.26
```

Smoke-tested against a real document containing dozens of WebP images: PDF renders fully with no `unrecognised format` warnings (compared to a clean master build, which warns once per image).

## Things done

- [x] Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [x] Tested, as applicable:
  - [ ] [NixOS test(s)](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests/README.md) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/tree/master/nixos/tests))
  - [ ] and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
  - [ ] or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/tree/master/pkgs/test)
  - [x] made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [x] 25.11 Release Notes (or backporting 25.05 and 25.11 Release notes)
  - [x] (Package updates) Added a release notes entry if the change is major or breaking
  - [x] (Module updates) Added a release notes entry if the change is significant
  - [x] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/522397
base-commit: d35646cf4a2df7236f1bcbb6270a54c25d23214e
