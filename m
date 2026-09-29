From: "xu-cheng" <xu-cheng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rubyPackages_4_0.rubocop: package is broken due to outdated dependencies
Date: Tue, 29 Sep 2026 22:54:42 +0000
Message-ID: <568415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/568415
X-GitHub-Login: xu-cheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

The `rubyPackages_4_0.rubocop` is completely broken due to outdated and conflicted dependency.

This issue can be solved by updating the following gems defined in https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/top-level/ruby-packages.nix
- `prism`
- `rubocop-ast`
- `unicode-emoji`

As there are many outdated gems defined in `ruby-packages.nix`, please consider to execute `maintainers/scripts/update-ruby-packages` to update all of them.

### Steps to reproduce
```sh
touch test.rb
nix run github:NixOS/nixpkgs/nixpkgs-unstable#rubyPackages_4_0.rubocop -- -A test.rb
```
### Expected behaviour

`rubocop` runs normally.

### Screenshots

_No response_

### Relevant log output
```console
/nix/store/ng7msk67rv3bzqss48rh65i1q9mh2rck-ruby-4.0.7/lib/ruby/4.0.0/rubygems/resolver/conflict.rb:48:in 'Gem::Resolver::Conflict#conflicting_dependencies': undefined method 'request' for nil (NoMethodError)

    [@failed_dep.dependency, @activated.request.dependency]
                                       ^^^^^^^^
        from /nix/store/ng7msk67rv3bzqss48rh65i1q9mh2rck-ruby-4.0.7/lib/ruby/4.0.0/rubygems/exceptions.rb:52:in 'Gem::DependencyResolutionError#conflicting_dependencies'
        from /nix/store/ng7msk67rv3bzqss48rh65i1q9mh2rck-ruby-4.0.7/lib/ruby/4.0.0/rubygems/exceptions.rb:46:in 'Gem::DependencyResolutionError#initialize'
        from /nix/store/ng7msk67rv3bzqss48rh65i1q9mh2rck-ruby-4.0.7/lib/ruby/4.0.0/rubygems/resolver.rb:189:in 'Exception.exception'
        from /nix/store/ng7msk67rv3bzqss48rh65i1q9mh2rck-ruby-4.0.7/lib/ruby/4.0.0/rubygems/resolver.rb:189:in 'Kernel#raise'
        from /nix/store/ng7msk67rv3bzqss48rh65i1q9mh2rck-ruby-4.0.7/lib/ruby/4.0.0/rubygems/resolver.rb:189:in 'Gem::Resolver#resolve'
        from /nix/store/ng7msk67rv3bzqss48rh65i1q9mh2rck-ruby-4.0.7/lib/ruby/4.0.0/rubygems/request_set.rb:410:in 'Gem::RequestSet#resolve'
        from /nix/store/ng7msk67rv3bzqss48rh65i1q9mh2rck-ruby-4.0.7/lib/ruby/4.0.0/rubygems/request_set.rb:422:in 'Gem::RequestSet#resolve_current'
        from /nix/store/ng7msk67rv3bzqss48rh65i1q9mh2rck-ruby-4.0.7/lib/ruby/4.0.0/rubygems.rb:234:in 'Gem.finish_resolve'
        from /nix/store/ng7msk67rv3bzqss48rh65i1q9mh2rck-ruby-4.0.7/lib/ruby/4.0.0/rubygems.rb:256:in 'block in Gem.find_and_activate_spec_for_exe'
        from /nix/store/ng7msk67rv3bzqss48rh65i1q9mh2rck-ruby-4.0.7/lib/ruby/4.0.0/rubygems.rb:254:in 'Thread::Mutex#synchronize'
        from /nix/store/ng7msk67rv3bzqss48rh65i1q9mh2rck-ruby-4.0.7/lib/ruby/4.0.0/rubygems.rb:254:in 'Gem.find_and_activate_spec_for_exe'
        from /nix/store/ng7msk67rv3bzqss48rh65i1q9mh2rck-ruby-4.0.7/lib/ruby/4.0.0/rubygems.rb:334:in 'Gem.activate_bin_path'
        from /nix/store/abdxz25l6xc9gp5i4k4xaa37zbhxiv87-ruby4.0-rubocop-1.80.2/bin/rubocop:18:in '<main>'
/nix/store/ng7msk67rv3bzqss48rh65i1q9mh2rck-ruby-4.0.7/lib/ruby/4.0.0/rubygems/vendor/molinillo/lib/molinillo/resolution.rb:317:in 'Gem::Molinillo::Resolver::Resolution#raise_error_unless_state': Unable to satisfy the following requirements: (Gem::Molinillo::VersionConflict)

- `unicode-emoji (= 4.1.0)` required by `user-specified dependency`
        from /nix/store/ng7msk67rv3bzqss48rh65i1q9mh2rck-ruby-4.0.7/lib/ruby/4.0.0/rubygems/vendor/molinillo/lib/molinillo/resolution.rb:299:in 'block in Gem::Molinillo::Resolver::Resolution#unwind_for_conflict'
        from /nix/store/ng7msk67rv3bzqss48rh65i1q9mh2rck-ruby-4.0.7/lib/ruby/4.0.0/rubygems/vendor/molinillo/lib/molinillo/resolution.rb:297:in 'Kernel#tap'
        from /nix/store/ng7msk67rv3bzqss48rh65i1q9mh2rck-ruby-4.0.7/lib/ruby/4.0.0/rubygems/vendor/molinillo/lib/molinillo/resolution.rb:297:in 'Gem::Molinillo::Resolver::Resolution#unwind_for_conflict'
        from /nix/store/ng7msk67rv3bzqss48rh65i1q9mh2rck-ruby-4.0.7/lib/ruby/4.0.0/rubygems/vendor/molinillo/lib/molinillo/resolution.rb:682:in 'Gem::Molinillo::Resolver::Resolution#attempt_to_activate'
        from /nix/store/ng7msk67rv3bzqss48rh65i1q9mh2rck-ruby-4.0.7/lib/ruby/4.0.0/rubygems/vendor/molinillo/lib/molinillo/resolution.rb:254:in 'Gem::Molinillo::Resolver::Resolution#process_topmost_state'
        from /nix/store/ng7msk67rv3bzqss48rh65i1q9mh2rck-ruby-4.0.7/lib/ruby/4.0.0/rubygems/vendor/molinillo/lib/molinillo/resolution.rb:182:in 'Gem::Molinillo::Resolver::Resolution#resolve'
        from /nix/store/ng7msk67rv3bzqss48rh65i1q9mh2rck-ruby-4.0.7/lib/ruby/4.0.0/rubygems/vendor/molinillo/lib/molinillo/resolver.rb:43:in 'Gem::Molinillo::Resolver#resolve'
        from /nix/store/ng7msk67rv3bzqss48rh65i1q9mh2rck-ruby-4.0.7/lib/ruby/4.0.0/rubygems/resolver.rb:186:in 'Gem::Resolver#resolve'
        from /nix/store/ng7msk67rv3bzqss48rh65i1q9mh2rck-ruby-4.0.7/lib/ruby/4.0.0/rubygems/request_set.rb:410:in 'Gem::RequestSet#resolve'
        from /nix/store/ng7msk67rv3bzqss48rh65i1q9mh2rck-ruby-4.0.7/lib/ruby/4.0.0/rubygems/request_set.rb:422:in 'Gem::RequestSet#resolve_current'
        from /nix/store/ng7msk67rv3bzqss48rh65i1q9mh2rck-ruby-4.0.7/lib/ruby/4.0.0/rubygems.rb:234:in 'Gem.finish_resolve'
        from /nix/store/ng7msk67rv3bzqss48rh65i1q9mh2rck-ruby-4.0.7/lib/ruby/4.0.0/rubygems.rb:256:in 'block in Gem.find_and_activate_spec_for_exe'
        from /nix/store/ng7msk67rv3bzqss48rh65i1q9mh2rck-ruby-4.0.7/lib/ruby/4.0.0/rubygems.rb:254:in 'Thread::Mutex#synchronize'
        from /nix/store/ng7msk67rv3bzqss48rh65i1q9mh2rck-ruby-4.0.7/lib/ruby/4.0.0/rubygems.rb:254:in 'Gem.find_and_activate_spec_for_exe'
        from /nix/store/ng7msk67rv3bzqss48rh65i1q9mh2rck-ruby-4.0.7/lib/ruby/4.0.0/rubygems.rb:334:in 'Gem.activate_bin_path'
        from /nix/store/abdxz25l6xc9gp5i4k4xaa37zbhxiv87-ruby4.0-rubocop-1.80.2/bin/rubocop:18:in '<main>'
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.33.2-microsoft-standard-WSL2, NixOS, 26.05 (Yarara), 26.05.20260927.cf5e765`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - channels(root): `""`
 - nixpkgs: `/nix/store/3a5jzlyfgc4imvkf2qibs5yb35nf0lz1-source`

### Notify maintainers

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
GitHub: https://github.com/NixOS/nixpkgs/issues/568415
