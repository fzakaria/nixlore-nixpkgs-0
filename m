From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] rubyPackages: Add version regression checks + fix regressions
Date: Fri, 14 Nov 2025 16:55:23 +0000
Message-ID: <461637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461637
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR adds a check for regressions in the Ruby maintainers script, and resets the history to before the "big regressions" happened, then updates the package set appropriately without regressing *compared to before those regressions*.

This technically causes a few regressions compared to the current state in `nixos-unstable`, but this is a fair tradeoff to actually unbreak a lot of breakage.

This situation was noticed when looking at the [breakage](https://github.com/Jovian-Experiments/Jovian-NixOS/actions/runs/19145372455/job/54721469245) of the [Jovian NixOS](https://github.com/Jovian-Experiments/Jovian-NixOS/) website/documentation build.

*Coincidentally* I was already looking at the situation of `rubyPackages` and the security implications for work, and was already planning on revamping the maintainer script to ensure regressions wouldn't be a thing.

* * *

What is the problem?
--------------------

A pair of updates to the Nixpgs *gemset* used for `ruby.withPackages` severely regressed a lot of gems.

 - https://github.com/NixOS/nixpkgs/pull/442347
 - https://github.com/NixOS/nixpkgs/pull/443679

The second one aimed at fixing the regressions of the first, but ended-up causing worse regressions down the line.

Ideally we would want to always keep all specified gems to their most up-to-date version, but that's not possible. The requirements from those gems all conflict.

This may require a rethink about how Gems should be packaged in Nixpkgs.

I am pretty sure there are different reasons for which the gems were added,
of those I can see at least two use-cases:

 - Using a CLI tool
 - Using a ruby library (or, you know, a gem)

Using a CLI tool is pretty self-explanatory, and probably should require being implemented outside of the `ruby-packages.nix` gemset. These are less likely to need to be `require`'d into users's code, if not entirely unlikely, and would help lessen the burden of resolving version bounds.

For example, anything that is exposed to the main Nixpkgs package set should be its own discrete gemset. While it should be its own gemset, they should be managed in proximity to this big generic gemset. They should be updated as frequently or, well, the whole gemsets should be updated more frequently!

Then, some more *topical* gemsets should probably be packaged independently. For example, `rails` should be on its own, just like `camping`. In other words, "framework"-ish gemsets would likely be better either standalone, or even sharing *some* additional common gems.

Finally, this is *necessarily* going to be inconvenient at some point for end-users, especially if we continue "just" adding gems to the main gemset. Version conflicts will probably only continue appearing.

The short term should be:

 - Fix tooling to prevent regressions (done!)
 - Unregress what was recently regressed (suggested!)
 - Extricate the difficult bits out to re-instate the now-newly-regressed packages

Then the medium-to-long term plan should be:

 - Keep `.withPackages` mainly for `require` in scripts (or `irb`).
 - Package *applications* in a more managed manner, in their own gemsets.
 - Provide a “cheaty” way for end-users to create "better" ad-hoc environments?

I'm not sure how likely or unlikely it would be. It's more of an open thought to be fair.

What we've lost
---------------

These are the regressions compared to `109b9812728b3b25888771a038149f3a229cfe3d^`.

When comparing the current `Gemfile` pins with `gemset.nix` before the big regression event.

A couple of gems have regressed to a version at least ten years older!

Some of those packages are aliased as "Nixpkgs" packages, too:

 - `rubocop = rubyPackages.rubocop;`

And some are used as examples in Nixpkgs:
```nix
    writeRubyBin "test-writers-ruby-bin" { libraries = [ rubyPackages.rubocop ]; }
    writeRuby "example" { libraries = [ pkgs.rubyPackages.git ]; }
```
And that's only for *specified* gems!

Other non-specified gems, which are still part of the exposed package set in Nixpkgs, also have been regressed.

**The full list:**
- Version regression for specified gem "addressable", from "2.8.7" to "2.4.0"
 - Version regression for specified gem "cf-uaac", from "4.28.0" to "2.0.3"
 - Version regression for specified gem "cocoapods", from "1.16.2" to "0.2.0"
 - Version regression for specified gem "cocoapods-coverage", from "0.0.6" to "0.0.5"
 - Version regression for specified gem "dip", from "8.2.5" to "8.1.0"
 - Version regression for specified gem "git", from "3.0.0" to "1.11.0"
 - Version regression for specified gem "github-pages", from "232" to "87"
 - Version regression for specified gem "jekyll", from "3.10.0" to "3.1.6"
 - Version regression for specified gem "jekyll-archives", from "2.3.0" to "2.1.1"
 - Version regression for specified gem "jekyll-spaceship", from "0.10.2" to "0.4.1"
 - Version regression for specified gem "jekyll-webmention_io", from "4.0.0" to "2.0.8"
 - Version regression for specified gem "kramdown-rfc2629", from "1.7.29" to "1.0.32"
 - Version regression for specified gem "public_suffix", from "4.0.7" to "1.5.3"
 - Version regression for specified gem "rubocop", from "1.75.2" to "0.92.0"
 - Version regression for specified gem "rubocop-performance", from "1.25.0" to "1.8.1"
 - Version regression for specified gem "solargraph", from "0.54.0" to "0.39.17"
 - Version regression for specified gem "standard", from "1.49.0" to "0.7"
 - Version regression for specified gem "typhoeus", from "1.4.1" to "0.8.0"
 - Version regression for non-specified gem "cf-uaa-lib", from "4.0.9" to "2.0.1"
 - Version regression for non-specified gem "claide", from "1.1.0" to "0.9.1"
 - Version regression for non-specified gem "clamp", from "1.3.2" to "0.6.5"
 - Version regression for non-specified gem "colorator", from "1.1.0" to "0.1"
 - Version regression for non-specified gem "gemoji", from "3.0.1" to "2.1.0"
 - Version regression for non-specified gem "github-pages-health-check", from "1.18.2" to "1.1.0"
 - Version regression for non-specified gem "jekyll-coffeescript", from "1.2.2" to "1.0.1"
 - Version regression for non-specified gem "jekyll-feed", from "0.17.0" to "0.5.1"
 - Version regression for non-specified gem "jekyll-gist", from "1.5.0" to "1.4.0"
 - Version regression for non-specified gem "jekyll-github-metadata", from "2.16.1" to "2.0.2"
 - Version regression for non-specified gem "jekyll-mentions", from "1.6.0" to "1.1.3"
 - Version regression for non-specified gem "jekyll-redirect-from", from "0.16.0" to "0.11.0"
 - Version regression for non-specified gem "jekyll-sass-converter", from "1.5.2" to "1.3.0"
 - Version regression for non-specified gem "jekyll-seo-tag", from "2.8.0" to "2.0.0"
 - Version regression for non-specified gem "jekyll-sitemap", from "1.4.0" to "0.10.0"
 - Version regression for non-specified gem "jekyll-watch", from "2.2.1" to "1.5.1"
 - Version regression for non-specified gem "jemoji", from "0.13.0" to "0.6.2"
 - Version regression for non-specified gem "kramdown", from "2.4.0" to "1.11.1"
 - Version regression for non-specified gem "launchy", from "3.1.1" to "2.4.3"
 - Version regression for non-specified gem "liquid", from "4.0.4" to "3.0.6"
 - Version regression for non-specified gem "listen", from "3.9.0" to "3.0.6"
 - Version regression for non-specified gem "parser", from "3.3.8.0" to "2.7.2.0"
 - Version regression for non-specified gem "rackup", from "2.2.1" to "2.1.0"
 - Version regression for non-specified gem "reverse_markdown", from "3.0.0" to "2.1.1"
 - Version regression for non-specified gem "rouge", from "3.30.0" to "1.11.1"
 - Version regression for non-specified gem "rubocop-ast", from "1.44.1" to "1.4.1"
 - Version regression for non-specified gem "slather", from "2.8.5" to "1.3.0"
 - Version regression for non-specified gem "unicode-display_width", from "3.1.4" to "1.8.0"
 - Version regression for non-specified gem "xcodeproj", from "1.27.0" to "0.28.2"

This list of regression is *caused* by using the following diff on the state before regressions:
```diff
--- a/pkgs/development/ruby-modules/with-packages/Gemfile
+++ b/pkgs/development/ruby-modules/with-packages/Gemfile
@@ -12 +12 @@ gem 'cairo-gobject'
-gem 'camping'
+gem 'camping', '~> 3'
@@ -118 +118 @@ gem 'pwntools'
-gem 'rails'
+gem 'rails', '~> 8'
@@ -138 +138 @@ gem 'ruby-vips'
-gem 'rubyzip'
+gem 'rubyzip', '~>3'
```
The regressions comparing my rewritten history and current NixOS unstable
-------------------------------------------------------------------------

This is what I propose we go through to fix the 18 specified regressions, and 29 non-specified regressions.

The following three regressions would be side-effects of going back to a less regressed state.

 - Version regression for specified gem "ethon", from "0.17.0" to "0.16.0"
 - Version regression for non-specified gem "colored2", from "4.0.3" to "3.1.2"
 - Version regression for non-specified gem "terminal-table", from "1.8.0" to "1.6.0"

The following regressions come from directly undoing the pin that are causing the major regressions.
Of note, all the non-specified gems are basically parts of rails.

 - Version regression for specified gem "camping", from "3.1.0" to "2.1.532"
 - Version regression for specified gem "rails", from "8.0.2.1" to "7.2.3"
 - Version regression for specified gem "rubyzip", from "3.1.0" to "2.4.1"
 - Version regression for non-specified gem "actioncable", from "8.0.2.1" to "7.2.3"
 - Version regression for non-specified gem "actionmailbox", from "8.0.2.1" to "7.2.3"
 - Version regression for non-specified gem "actionmailer", from "8.0.2.1" to "7.2.3"
 - Version regression for non-specified gem "actionpack", from "8.0.2.1" to "7.2.3"
 - Version regression for non-specified gem "actiontext", from "8.0.2.1" to "7.2.3"
 - Version regression for non-specified gem "actionview", from "8.0.2.1" to "7.2.3"
 - Version regression for non-specified gem "activejob", from "8.0.2.1" to "7.2.3"
 - Version regression for non-specified gem "activemodel", from "8.0.2.1" to "7.2.3"
 - Version regression for non-specified gem "activerecord", from "8.0.2.1" to "7.2.3"
 - Version regression for non-specified gem "activestorage", from "8.0.2.1" to "7.2.3"
 - Version regression for non-specified gem "activesupport", from "8.0.2.1" to "7.2.3"
 - Version regression for non-specified gem "railties", from "8.0.2.1" to "7.2.3"

This is the proposed fix:
```diff
@@ -12 +12 @@ gem 'cairo-gobject'
-gem 'camping'
+gem 'camping', '~> 2.1.532'
@@ -54 +59 @@ gem 'erb-formatter'
-gem 'ethon'
+gem 'ethon', '~> 0.16.0'
@@ -118 +128 @@ gem 'pwntools'
-gem 'rails'
+gem 'rails', '~> 7.2'
```
* * *

 - cc @kirillrdy, author of previous changes
 - cc @l0b0, who got involved reviewing the regression fixes
 - cc @h0nIg, who may have some thoughts or insight? Not 100% sure why I think so.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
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
GitHub: https://github.com/NixOS/nixpkgs/pull/461637
base-commit: 2ca93b169b74770f5b4e4587ea9f2b588ccd9e39
