From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jekyll: Tries to construct mini_magick with too many arguments
Date: Mon, 24 Nov 2025 22:59:21 +0000
Message-ID: <464647.c3573068960@nixpkgs.nixlore.dev>
In-Reply-To: <464647@nixpkgs.nixlore.dev>
References: <464647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/464647#issuecomment-3573068960
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some observations... Sorry, this is a lot. These are not simple issues.

* * *

First, note that the previous update that this fixes (109b9812728b3b25888771a038149f3a229cfe3d) is AFAICT the first actual commit with the regression.

 - https://github.com/NixOS/nixpkgs/commit/109b9812728b3b25888771a038149f3a229cfe3d#diff-7a4f744ca6d6a588da5fee0b79d0a5b78614fc3f5570b734f31374ab6f492b34L2846-R2487

The `jekyll-favicon` package also was left at `0.2.9`.

So while I haven't checked if your project built against the previous state, the root cause is not the fixes to the regressions. It is the usual gem updates process.

* * *

Quoting from my thoughts about the `ruby.withPackages` situation in the linked PR:

> *Similarly* to all that, `jekyll` might be something that can be removed from `rubyPackages`, as it has its own gemset (`pkgs/by-name/je/jekyll/*/gemset.nix`).

This might be what tips the scales for removing this.

The `jekyll-favicon` is outdated, so instead of holding back `mini_magick` due to a broken dependency specification, let's see why `jekyll-favicon` is not being updated.

```diff
diff --git i/pkgs/development/ruby-modules/with-packages/Gemfile w/pkgs/development/ruby-modules/with-packages/Gemfile
index 15beee6b0113..08ae1f494ef2 100644
--- i/pkgs/development/ruby-modules/with-packages/Gemfile
+++ w/pkgs/development/ruby-modules/with-packages/Gemfile
@@ -91,7 +91,7 @@ gem 'idn-ruby'
 gem 'jbuilder'
 gem 'jekyll'
 gem 'jekyll-archives'
-gem 'jekyll-favicon'
+gem 'jekyll-favicon', '~> 1.0.0'
 gem 'jekyll-spaceship'
 gem 'jekyll-webmention_io'
 gem 'jmespath'
```

Gem upgrade aborted with the following failures:

 - Version regression for specified gem "mini_magick", from "5.3.1" to "4.13.2"

So currently the `jekyll-favicon` gem is being held back by dependency resolution because `mini_magick`'s current version is (appropriately) too high... but why is it *just now* too high?

The exact cause of the problem is two-fold:

 - [`mini_magick` `>= 5.3.0` broke the API compatibility](https://github.com/minimagick/minimagick/commit/ed928b18107793cd144a681180f9c79e59d6b8cd)
 - `jekyll-favicon` is using a [deprecated facility from `mini_magick`](https://github.com/minimagick/minimagick/issues/600#issuecomment-3559706555), while [the version specifier was too lenient](https://github.com/afaundez/jekyll-favicon/blob/5958ae201e936aba3a44a0f8083f5e68c5e57442/jekyll-favicon.gemspec#L35), which has now [been fixed](https://github.com/afaundez/jekyll-favicon/commit/f5b59e5bb0fbb26037bc47f2bc825ce8378bf97f).

So the combination of issues is:

 - `jekyll-favicon` *had* the wrong version specifier for `mini_magick`.
 - `bundler` dutifully tries to make what is being asked of it possible.
   - the newer `mini_magick` version can be satisfied only by keeping `jekyll-favicon` at the older `0.2.9`
 - `mini_magick` just recently became incompatible with (AFAIUI) its `4.x` series API.

To me, that makes it sound like `jekyll-favicon` is fundamentally incompatible with a global package set.

Like hinted at previously, [we do have a Jekyll-specific package set](https://github.com/NixOS/nixpkgs/tree/master/pkgs/by-name/je/jekyll). In your instance, it would likely be the more correct option to rely on that package set... [And I think that's what you previously had in mind, at least in part](https://github.com/NixOS/nixpkgs/pull/443679#issuecomment-3304503284)...

The only package missing is one that is a transitive dependency of `github-pages`, the `minima` package. Which is a theme [from the jekyll organization](https://github.com/jekyll/minima), so it would be fine IMO to add it to the "full" jekyll package set.
