From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] inspec: 6.6.0 -> 7.0.95
Date: Wed, 03 Dec 2025 23:57:33 +0000
Message-ID: <467650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467650
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/inspec/inspec/blob/v7.0.95/CHANGELOG.md

The change to the license is not new: our tag has been incorrect for a while.
I would attempt to prove this by running the program on a release branch, but `/nix/store/as2yk4gdj6mn7y157i5r20fqxvkmgcay-inspec-6.6.0/bin/inspec` (which is what I get when building on 25.05 x86_64-linux) gives a dependency conflict error. (reproduced below)
So you'll have to accept https://github.com/inspec/inspec/blob/v6.6.0/Chef-EULA.

I add a passthru test to prevent that dependency conflict error from recurring.

Closes: #406454

Fixes: CVE-2024-49761 and others

 Dependency conflict error on 25.05
```
/nix/store/f6qc7zfzwi5zkjf5qjyk7r4xa2pc6rrn-ruby-3.3.9/lib/ruby/3.3.0/rubygems/resolver/conflict.rb:48:in `conflicting_dependencies': undefined method `request' for nil (NoMethodError)

    [@failed_dep.dependency, @activated.request.dependency]
                                       ^^^^^^^^
        from /nix/store/f6qc7zfzwi5zkjf5qjyk7r4xa2pc6rrn-ruby-3.3.9/lib/ruby/3.3.0/rubygems/exceptions.rb:61:in `conflicting_dependencies'
        from /nix/store/f6qc7zfzwi5zkjf5qjyk7r4xa2pc6rrn-ruby-3.3.9/lib/ruby/3.3.0/rubygems/exceptions.rb:55:in `initialize'
        from /nix/store/f6qc7zfzwi5zkjf5qjyk7r4xa2pc6rrn-ruby-3.3.9/lib/ruby/3.3.0/rubygems/resolver.rb:189:in `exception'
        from /nix/store/f6qc7zfzwi5zkjf5qjyk7r4xa2pc6rrn-ruby-3.3.9/lib/ruby/3.3.0/rubygems/resolver.rb:189:in `raise'
        from /nix/store/f6qc7zfzwi5zkjf5qjyk7r4xa2pc6rrn-ruby-3.3.9/lib/ruby/3.3.0/rubygems/resolver.rb:189:in `rescue in resolve'
        from /nix/store/f6qc7zfzwi5zkjf5qjyk7r4xa2pc6rrn-ruby-3.3.9/lib/ruby/3.3.0/rubygems/resolver.rb:187:in `resolve'
        from /nix/store/f6qc7zfzwi5zkjf5qjyk7r4xa2pc6rrn-ruby-3.3.9/lib/ruby/3.3.0/rubygems/request_set.rb:413:in `resolve'
        from /nix/store/wnim1p5a16mfhl8ydqaxh9fs62clcz22-ruby3.3-inspec-core-6.6.0/lib/ruby/gems/3.3.0/gems/inspec-core-6.6.0/lib/inspec/plugin/v2/loader.rb:340:in `detect_system_plugins'
        from /nix/store/wnim1p5a16mfhl8ydqaxh9fs62clcz22-ruby3.3-inspec-core-6.6.0/lib/ruby/gems/3.3.0/gems/inspec-core-6.6.0/lib/inspec/plugin/v2/loader.rb:34:in `initialize'
        from /nix/store/wnim1p5a16mfhl8ydqaxh9fs62clcz22-ruby3.3-inspec-core-6.6.0/lib/ruby/gems/3.3.0/gems/inspec-core-6.6.0/lib/inspec/cli.rb:628:in `new'
        from /nix/store/wnim1p5a16mfhl8ydqaxh9fs62clcz22-ruby3.3-inspec-core-6.6.0/lib/ruby/gems/3.3.0/gems/inspec-core-6.6.0/lib/inspec/cli.rb:628:in `<top (required)>'
        from /nix/store/f6qc7zfzwi5zkjf5qjyk7r4xa2pc6rrn-ruby-3.3.9/lib/ruby/3.3.0/bundled_gems.rb:69:in `require'
        from /nix/store/f6qc7zfzwi5zkjf5qjyk7r4xa2pc6rrn-ruby-3.3.9/lib/ruby/3.3.0/bundled_gems.rb:69:in `block (2 levels) in replace_require'
        from /nix/store/q5zp9bdkg9sid4hnsbpn6dc2h49vkjxh-inspec-6.6.0/lib/ruby/gems/3.3.0/gems/inspec-bin-6.6.0/bin/inspec:10:in `<top (required)>'
        from ./result/bin/inspec:35:in `load'
        from ./result/bin/inspec:35:in `<main>'
/nix/store/f6qc7zfzwi5zkjf5qjyk7r4xa2pc6rrn-ruby-3.3.9/lib/ruby/3.3.0/rubygems/vendor/molinillo/lib/molinillo/resolution.rb:317:in `raise_error_unless_state': Unable to satisfy the following requirements: (Gem::Molinillo::VersionConflict)

- `k8s-ruby (~> 0.14.0)` required by `train-kubernetes-0.1.12`
        from /nix/store/f6qc7zfzwi5zkjf5qjyk7r4xa2pc6rrn-ruby-3.3.9/lib/ruby/3.3.0/rubygems/vendor/molinillo/lib/molinillo/resolution.rb:299:in `block in unwind_for_conflict'
        from <internal:kernel>:90:in `tap'
        from /nix/store/f6qc7zfzwi5zkjf5qjyk7r4xa2pc6rrn-ruby-3.3.9/lib/ruby/3.3.0/rubygems/vendor/molinillo/lib/molinillo/resolution.rb:297:in `unwind_for_conflict'
        from /nix/store/f6qc7zfzwi5zkjf5qjyk7r4xa2pc6rrn-ruby-3.3.9/lib/ruby/3.3.0/rubygems/vendor/molinillo/lib/molinillo/resolution.rb:682:in `attempt_to_activate'
        from /nix/store/f6qc7zfzwi5zkjf5qjyk7r4xa2pc6rrn-ruby-3.3.9/lib/ruby/3.3.0/rubygems/vendor/molinillo/lib/molinillo/resolution.rb:254:in `process_topmost_state'
        from /nix/store/f6qc7zfzwi5zkjf5qjyk7r4xa2pc6rrn-ruby-3.3.9/lib/ruby/3.3.0/rubygems/vendor/molinillo/lib/molinillo/resolution.rb:182:in `resolve'
        from /nix/store/f6qc7zfzwi5zkjf5qjyk7r4xa2pc6rrn-ruby-3.3.9/lib/ruby/3.3.0/rubygems/vendor/molinillo/lib/molinillo/resolver.rb:43:in `resolve'
        from /nix/store/f6qc7zfzwi5zkjf5qjyk7r4xa2pc6rrn-ruby-3.3.9/lib/ruby/3.3.0/rubygems/resolver.rb:186:in `resolve'
        from /nix/store/f6qc7zfzwi5zkjf5qjyk7r4xa2pc6rrn-ruby-3.3.9/lib/ruby/3.3.0/rubygems/request_set.rb:413:in `resolve'
        from /nix/store/wnim1p5a16mfhl8ydqaxh9fs62clcz22-ruby3.3-inspec-core-6.6.0/lib/ruby/gems/3.3.0/gems/inspec-core-6.6.0/lib/inspec/plugin/v2/loader.rb:340:in `detect_system_plugins'
        from /nix/store/wnim1p5a16mfhl8ydqaxh9fs62clcz22-ruby3.3-inspec-core-6.6.0/lib/ruby/gems/3.3.0/gems/inspec-core-6.6.0/lib/inspec/plugin/v2/loader.rb:34:in `initialize'
        from /nix/store/wnim1p5a16mfhl8ydqaxh9fs62clcz22-ruby3.3-inspec-core-6.6.0/lib/ruby/gems/3.3.0/gems/inspec-core-6.6.0/lib/inspec/cli.rb:628:in `new'
        from /nix/store/wnim1p5a16mfhl8ydqaxh9fs62clcz22-ruby3.3-inspec-core-6.6.0/lib/ruby/gems/3.3.0/gems/inspec-core-6.6.0/lib/inspec/cli.rb:628:in `<top (required)>'
        from /nix/store/f6qc7zfzwi5zkjf5qjyk7r4xa2pc6rrn-ruby-3.3.9/lib/ruby/3.3.0/bundled_gems.rb:69:in `require'
        from /nix/store/f6qc7zfzwi5zkjf5qjyk7r4xa2pc6rrn-ruby-3.3.9/lib/ruby/3.3.0/bundled_gems.rb:69:in `block (2 levels) in replace_require'
        from /nix/store/q5zp9bdkg9sid4hnsbpn6dc2h49vkjxh-inspec-6.6.0/lib/ruby/gems/3.3.0/gems/inspec-bin-6.6.0/bin/inspec:10:in `<top (required)>'
        from ./result/bin/inspec:35:in `load'
        from ./result/bin/inspec:35:in `<main>'
```
## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] x86_64-darwin
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/467650
base-commit: 0ccac652b5b656be9e5715f9421d74694d51b60b
