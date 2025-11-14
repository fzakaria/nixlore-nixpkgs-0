From: "XYenon" <XYenon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] rubyPackages: fix rubocop
Date: Fri, 14 Nov 2025 09:17:33 +0000
Message-ID: <461517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461517
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pin rubocop to ~> 1, unpin and downgrade rubyzip to 2.4.1

Fix rubocop error
Details
```
Ignoring debug-1.9.2 because its extensions are not built. Try: gem pristine debug --version 1.9.2
Ignoring racc-1.7.3 because its extensions are not built. Try: gem pristine racc --version 1.7.3
Ignoring rbs-3.4.0 because its extensions are not built. Try: gem pristine rbs --version 3.4.0
<internal:/nix/store/1bkgcsf7qfk2pbi3a1pnd8q1vlz2zk3q-ruby-3.3.9/lib/ruby/3.3.0/rubygems/core_ext/kernel_require.rb>:139:in `require': cannot load such file -- racc/parser (LoadError)
	from <internal:/nix/store/1bkgcsf7qfk2pbi3a1pnd8q1vlz2zk3q-ruby-3.3.9/lib/ruby/3.3.0/rubygems/core_ext/kernel_require.rb>:139:in `require'
	from /nix/store/7if5xiild26sl0vf4bh2zfpg23vmyiip-ruby3.3-parser-2.7.2.0/lib/ruby/gems/3.3.0/gems/parser-2.7.2.0/lib/parser.rb:12:in `<top (required)>'
	from <internal:/nix/store/1bkgcsf7qfk2pbi3a1pnd8q1vlz2zk3q-ruby-3.3.9/lib/ruby/3.3.0/rubygems/core_ext/kernel_require.rb>:139:in `require'
	from <internal:/nix/store/1bkgcsf7qfk2pbi3a1pnd8q1vlz2zk3q-ruby-3.3.9/lib/ruby/3.3.0/rubygems/core_ext/kernel_require.rb>:139:in `require'
	from /nix/store/48x8qilpgi771bri965pl77vkilzwgwa-ruby3.3-rubocop-ast-1.4.1/lib/ruby/gems/3.3.0/gems/rubocop-ast-1.4.1/lib/rubocop/ast.rb:3:in `<top (required)>'
	from /nix/store/48x8qilpgi771bri965pl77vkilzwgwa-ruby3.3-rubocop-ast-1.4.1/lib/ruby/gems/3.3.0/gems/rubocop-ast-1.4.1/lib/rubocop-ast.rb:3:in `require_relative'
	from /nix/store/48x8qilpgi771bri965pl77vkilzwgwa-ruby3.3-rubocop-ast-1.4.1/lib/ruby/gems/3.3.0/gems/rubocop-ast-1.4.1/lib/rubocop-ast.rb:3:in `<top (required)>'
	from <internal:/nix/store/1bkgcsf7qfk2pbi3a1pnd8q1vlz2zk3q-ruby-3.3.9/lib/ruby/3.3.0/rubygems/core_ext/kernel_require.rb>:139:in `require'
	from <internal:/nix/store/1bkgcsf7qfk2pbi3a1pnd8q1vlz2zk3q-ruby-3.3.9/lib/ruby/3.3.0/rubygems/core_ext/kernel_require.rb>:139:in `require'
	from /nix/store/ssc8zpq24ycb0grnpkyi2d8k3vcgcm9q-ruby3.3-rubocop-0.92.0/lib/ruby/gems/3.3.0/gems/rubocop-0.92.0/lib/rubocop.rb:14:in `<top (required)>'
	from <internal:/nix/store/1bkgcsf7qfk2pbi3a1pnd8q1vlz2zk3q-ruby-3.3.9/lib/ruby/3.3.0/rubygems/core_ext/kernel_require.rb>:139:in `require'
	from <internal:/nix/store/1bkgcsf7qfk2pbi3a1pnd8q1vlz2zk3q-ruby-3.3.9/lib/ruby/3.3.0/rubygems/core_ext/kernel_require.rb>:139:in `require'
	from /nix/store/ssc8zpq24ycb0grnpkyi2d8k3vcgcm9q-ruby3.3-rubocop-0.92.0/lib/ruby/gems/3.3.0/gems/rubocop-0.92.0/exe/rubocop:6:in `<top (required)>'
	from /nix/store/ssc8zpq24ycb0grnpkyi2d8k3vcgcm9q-ruby3.3-rubocop-0.92.0/bin/rubocop:18:in `load'
	from /nix/store/ssc8zpq24ycb0grnpkyi2d8k3vcgcm9q-ruby3.3-rubocop-0.92.0/bin/rubocop:18:in `<main>'
```
## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/461517
base-commit: 28b53f5b6d2203528e833a6d3483b72b6a4aabe3
