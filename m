From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: jekyll: Tries to construct mini_magick with too many arguments
Date: Mon, 24 Nov 2025 18:36:17 +0000
Message-ID: <464647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/464647
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

It looks like b78ad26add228472b529d5d6270fba447dba74cc broke [my repo](https://gitlab.com/engmark/engmark.gitlab.io/). It's currently at commit 8346ff632e3a7b25f3e5a7dd98b72755eae3bb0f, which is the last working commit. If I upgrade, things break (see below).

### Steps to reproduce
```bash
git clone git@gitlab.com:engmark/engmark.gitlab.io.git
nix flake update --override-input nixpkgs github:NixOS/nixpkgs/b78ad26add228472b529d5d6270fba447dba74cc
nix run .#build -- "./public"
```
### Expected behaviour

Should work as before

### Screenshots

_No response_

### Relevant log output
```console
❯ nix flake update --override-input nixpkgs github:NixOS/nixpkgs/b78ad26add228472b529d5d6270fba447dba74cc && nix run .#build -- "./public"
warning: updating lock file "/home/victor/my projects/engmark.gitlab.io/flake.lock":
• Updated input 'nixpkgs':
    'github:NixOS/nixpkgs/8346ff632e3a7b25f3e5a7dd98b72755eae3bb0f?narHash=sha256-ux/SC0RlJ0WT04LCZzHq7obWSwUXt0JXaVzA7a/pN2A%3D' (2025-11-15)
  → 'github:NixOS/nixpkgs/b78ad26add228472b529d5d6270fba447dba74cc?narHash=sha256-ja4DQpyvQiHN3hMmCApB5QWPVpFznkkCBBaN3IV5oEI%3D' (2025-11-15)
warning: Git tree '/home/victor/my projects/engmark.gitlab.io' is dirty
Ignoring debug-1.9.2 because its extensions are not built. Try: gem pristine debug --version 1.9.2
Ignoring racc-1.7.3 because its extensions are not built. Try: gem pristine racc --version 1.7.3
Ignoring rbs-3.4.0 because its extensions are not built. Try: gem pristine rbs --version 3.4.0
Ignoring debug-1.9.2 because its extensions are not built. Try: gem pristine debug --version 1.9.2
Ignoring racc-1.7.3 because its extensions are not built. Try: gem pristine racc --version 1.7.3
Ignoring rbs-3.4.0 because its extensions are not built. Try: gem pristine rbs --version 3.4.0
Ignoring debug-1.9.2 because its extensions are not built. Try: gem pristine debug --version 1.9.2
Ignoring racc-1.7.3 because its extensions are not built. Try: gem pristine racc --version 1.7.3
Ignoring rbs-3.4.0 because its extensions are not built. Try: gem pristine rbs --version 3.4.0
Ignoring debug-1.9.2 because its extensions are not built. Try: gem pristine debug --version 1.9.2
Ignoring racc-1.7.3 because its extensions are not built. Try: gem pristine racc --version 1.7.3
Ignoring rbs-3.4.0 because its extensions are not built. Try: gem pristine rbs --version 3.4.0
Configuration file: /home/victor/my projects/engmark.gitlab.io/_config.yml
Ignoring debug-1.9.2 because its extensions are not built. Try: gem pristine debug --version 1.9.2
Ignoring debug-1.9.2 because its extensions are not built. Try: gem pristine debug --version 1.9.2
Ignoring debug-1.9.2 because its extensions are not built. Try: gem pristine debug --version 1.9.2
Ignoring debug-1.9.2 because its extensions are not built. Try: gem pristine debug --version 1.9.2
Ignoring debug-1.9.2 because its extensions are not built. Try: gem pristine debug --version 1.9.2
Ignoring debug-1.9.2 because its extensions are not built. Try: gem pristine debug --version 1.9.2
Ignoring debug-1.9.2 because its extensions are not built. Try: gem pristine debug --version 1.9.2
Ignoring racc-1.7.3 because its extensions are not built. Try: gem pristine racc --version 1.7.3
Ignoring rbs-3.4.0 because its extensions are not built. Try: gem pristine rbs --version 3.4.0
            Source: /home/victor/my projects/engmark.gitlab.io
       Destination: ./public
 Incremental build: disabled. Enable with --incremental
      Generating... 
jekyll 3.10.0 | Error:  wrong number of arguments (given 0, expected 1)
/nix/store/9vi1fwp6b4434snnlpj86vc888i9z7j0-ruby3.3-mini_magick-5.3.1/lib/ruby/gems/3.3.0/gems/mini_magick-5.3.1/lib/mini_magick/tool.rb:30:in `new': wrong number of arguments (given 0, expected 1) (ArgumentError)
	from /nix/store/psjzg7bfis3bv1858c36al2h5x5srfqp-ruby3.3-jekyll-favicon-0.2.9/lib/ruby/gems/3.3.0/gems/jekyll-favicon-0.2.9/lib/image.rb:4:in `convert'
	from /nix/store/psjzg7bfis3bv1858c36al2h5x5srfqp-ruby3.3-jekyll-favicon-0.2.9/lib/ruby/gems/3.3.0/gems/jekyll-favicon-0.2.9/lib/jekyll/favicon/generator.rb:42:in `favicon_tempfile'
	from /nix/store/psjzg7bfis3bv1858c36al2h5x5srfqp-ruby3.3-jekyll-favicon-0.2.9/lib/ruby/gems/3.3.0/gems/jekyll-favicon-0.2.9/lib/jekyll/favicon/generator.rb:12:in `generate'
	from /nix/store/83yhh0k7gqab8m1csb2x6g1jig47qag2-ruby3.3-jekyll-3.10.0/lib/ruby/gems/3.3.0/gems/jekyll-3.10.0/lib/jekyll/site.rb:175:in `block in generate'
	from /nix/store/83yhh0k7gqab8m1csb2x6g1jig47qag2-ruby3.3-jekyll-3.10.0/lib/ruby/gems/3.3.0/gems/jekyll-3.10.0/lib/jekyll/site.rb:173:in `each'
	from /nix/store/83yhh0k7gqab8m1csb2x6g1jig47qag2-ruby3.3-jekyll-3.10.0/lib/ruby/gems/3.3.0/gems/jekyll-3.10.0/lib/jekyll/site.rb:173:in `generate'
	from /nix/store/83yhh0k7gqab8m1csb2x6g1jig47qag2-ruby3.3-jekyll-3.10.0/lib/ruby/gems/3.3.0/gems/jekyll-3.10.0/lib/jekyll/site.rb:70:in `process'
	from /nix/store/83yhh0k7gqab8m1csb2x6g1jig47qag2-ruby3.3-jekyll-3.10.0/lib/ruby/gems/3.3.0/gems/jekyll-3.10.0/lib/jekyll/command.rb:28:in `process_site'
	from /nix/store/83yhh0k7gqab8m1csb2x6g1jig47qag2-ruby3.3-jekyll-3.10.0/lib/ruby/gems/3.3.0/gems/jekyll-3.10.0/lib/jekyll/commands/build.rb:65:in `build'
	from /nix/store/83yhh0k7gqab8m1csb2x6g1jig47qag2-ruby3.3-jekyll-3.10.0/lib/ruby/gems/3.3.0/gems/jekyll-3.10.0/lib/jekyll/commands/build.rb:36:in `process'
	from /nix/store/83yhh0k7gqab8m1csb2x6g1jig47qag2-ruby3.3-jekyll-3.10.0/lib/ruby/gems/3.3.0/gems/jekyll-3.10.0/lib/jekyll/commands/build.rb:18:in `block (2 levels) in init_with_program'
	from /nix/store/k7yfyw7xibhbqhr8rg4gffpk0mnpz3fi-ruby3.3-mercenary-0.3.6/lib/ruby/gems/3.3.0/gems/mercenary-0.3.6/lib/mercenary/command.rb:220:in `block in execute'
	from /nix/store/k7yfyw7xibhbqhr8rg4gffpk0mnpz3fi-ruby3.3-mercenary-0.3.6/lib/ruby/gems/3.3.0/gems/mercenary-0.3.6/lib/mercenary/command.rb:220:in `each'
	from /nix/store/k7yfyw7xibhbqhr8rg4gffpk0mnpz3fi-ruby3.3-mercenary-0.3.6/lib/ruby/gems/3.3.0/gems/mercenary-0.3.6/lib/mercenary/command.rb:220:in `execute'
	from /nix/store/k7yfyw7xibhbqhr8rg4gffpk0mnpz3fi-ruby3.3-mercenary-0.3.6/lib/ruby/gems/3.3.0/gems/mercenary-0.3.6/lib/mercenary/program.rb:42:in `go'
	from /nix/store/k7yfyw7xibhbqhr8rg4gffpk0mnpz3fi-ruby3.3-mercenary-0.3.6/lib/ruby/gems/3.3.0/gems/mercenary-0.3.6/lib/mercenary.rb:19:in `program'
	from /nix/store/7rr0q5gwhsnrhml5wsfbk7lspmx5wvsb-ruby-gems/lib/ruby/gems/3.3.0/gems/jekyll-3.10.0/exe/jekyll:15:in `<top (required)>'
	from /nix/store/7rr0q5gwhsnrhml5wsfbk7lspmx5wvsb-ruby-gems/bin/jekyll:18:in `load'
	from /nix/store/7rr0q5gwhsnrhml5wsfbk7lspmx5wvsb-ruby-gems/bin/jekyll:18:in `<main>'
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.58, NixOS, 25.11 (Xantusia), 25.11.20251117.89c2b23`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"home-manager, nixos, nixos-hardware, nixos-stable-24.05"`
 - nixpkgs: `/nix/store/f640ps0hcp7w5jzg18djf8gdhl6r2rnl-source`

### Notify maintainers

@samueldr @kirillrdy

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
GitHub: https://github.com/NixOS/nixpkgs/issues/464647
