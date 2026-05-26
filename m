From: "ferguscollins" <ferguscollins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] rubywarrior: init at gem 0.2.0
Date: Tue, 26 May 2026 06:59:26 +0000
Message-ID: <524339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524339
X-GitHub-Login: ferguscollins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

Package gem for rubywarrior, a game for learning Ruby.

[ruby-warrior Github repo](https://github.com/ryanb/ruby-warrior)
[rubwarrior gem](https://rubygems.org/gems/rubywarrior)

## How to

1. `$ rubywarrior` (generates the game files)
2. program `player.rb` (see `README` on each level to see current abilities)
3. `$ rubywarrior` (runs `player.rb`)

Example `player.rb` file for floor 1:
```ruby
class Player
  def play_turn(warrior)
    warrior.walk!
  end
end
```
Example `player.rb` file for floor 2:
```ruby
class Player
  def play_turn(warrior)
    if warrior.feel.enemy?
      warrior.attack!
    else
      warrior.walk!
    end
  end
end
```
## Dev notes

1. `base64` gem is included in `Gemfile` to mute warnings about it not being available in base Ruby from version 3.4.0.
4. Github repo for this game is called `ruby-warrior` but the gem and executable are named `rubywarrior`. As the versioning is controlled by the gem, I have named this package `rubywarrior`.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - N/A [NixOS tests] in [nixos/tests].
  - N/A [Package tests] at `passthru.tests`.
  - N/A Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - N/A Package update: when the change is major or breaking.
- NixOS Release Notes
  - N/A Module addition: when adding a new NixOS module.
  - N/A Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/524339
base-commit: 97581bc7ab7e0df73479438cceda6b60c72be2dd
