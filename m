From: "expenses" <expenses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rubyPackages.jekyll: fails to run if theres a local Gemfile with conflicting version
Date: Sun, 24 Aug 2025 20:19:13 +0000
Message-ID: <436569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/436569
X-GitHub-Login: expenses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

Hi, I'm not sure if this is fixable but I'm trying to run jekyll from
```nix
(ruby.withPackages (ps:
      with ps; [
        jekyll
        minima
      ]))
```

in a github pages repo with a `Gemfile` that contains references `4.4.1` and I get this error:

```
Ignoring debug-1.9.2 because its extensions are not built. Try: gem pristine debug --version 1.9.2
Ignoring racc-1.7.3 because its extensions are not built. Try: gem pristine racc --version 1.7.3
Ignoring rbs-3.4.0 because its extensions are not built. Try: gem pristine rbs --version 3.4.0
Ignoring debug-1.9.2 because its extensions are not built. Try: gem pristine debug --version 1.9.2
Ignoring racc-1.7.3 because its extensions are not built. Try: gem pristine racc --version 1.7.3
Ignoring rbs-3.4.0 because its extensions are not built. Try: gem pristine rbs --version 3.4.0
/nix/store/xz4msjk94m7r5kn7fpi186w0vn9lm839-ruby-3.3.8/lib/ruby/3.3.0/bundler/resolver.rb:354:in `raise_not_found!': Could not find gem 'jekyll (~> 4.4.1)' in locally installed gems. (Bundler::GemNotFound)

The source contains the following gems matching 'jekyll':
  * jekyll-3.10.0
	from /nix/store/xz4msjk94m7r5kn7fpi186w0vn9lm839-ruby-3.3.8/lib/ruby/3.3.0/bundler/resolver.rb:445:in `block in prepare_dependencies'
...
```

Ideally, the way that jekyll is wrapped should be such that any kind of local `Gemfile` is ignored as I don't think it's ever going to result in something good. `jekyll serve` etc works fine if the file is removed.

### Steps to reproduce

See above

### Expected behaviour

Jekyll serve should work

### Screenshots

_No response_

### Relevant log output

```console
Ignoring debug-1.9.2 because its extensions are not built. Try: gem pristine debug --version 1.9.2
Ignoring racc-1.7.3 because its extensions are not built. Try: gem pristine racc --version 1.7.3
Ignoring rbs-3.4.0 because its extensions are not built. Try: gem pristine rbs --version 3.4.0
Ignoring debug-1.9.2 because its extensions are not built. Try: gem pristine debug --version 1.9.2
Ignoring racc-1.7.3 because its extensions are not built. Try: gem pristine racc --version 1.7.3
Ignoring rbs-3.4.0 because its extensions are not built. Try: gem pristine rbs --version 3.4.0
/nix/store/xz4msjk94m7r5kn7fpi186w0vn9lm839-ruby-3.3.8/lib/ruby/3.3.0/bundler/resolver.rb:354:in `raise_not_found!': Could not find gem 'jekyll (~> 4.4.1)' in locally installed gems. (Bundler::GemNotFound)

The source contains the following gems matching 'jekyll':
  * jekyll-3.10.0
	from /nix/store/xz4msjk94m7r5kn7fpi186w0vn9lm839-ruby-3.3.8/lib/ruby/3.3.0/bundler/resolver.rb:445:in `block in prepare_dependencies'
...
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.42, NixOS, 25.11 (Xantusia), 25.11.20250819.2007595`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `"nixos-24.05"`
 - nixpkgs: `/nix/store/pxnx7dbr0pz3qpgw2r315wdbb00afdw7-source`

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
GitHub: https://github.com/NixOS/nixpkgs/issues/436569
