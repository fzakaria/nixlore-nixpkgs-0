From: "liammcdermott" <liammcdermott@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] build-support/php: fix regression in `buildComposerProject2`
Date: Thu, 01 Jan 2026 06:18:58 +0000
Message-ID: <475201.c3703318246@nixpkgs.nixlore.dev>
In-Reply-To: <475201@nixpkgs.nixlore.dev>
References: <475201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475201#issuecomment-3703318246
X-GitHub-Login: liammcdermott
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The kimai issue was due to `composer` defaulting to `topLevel.php.packages.composer`. If `php` was set in the parameters but `composer` was not, then `composer` would use a different PHP package than the rest of the derivation, then when `composer` was run and it checked its environment it would find missing dependencies, and for kimai specifically it would throw an error about `ext-xsl`.

The resolution was to default `php` to `topLevel.php`, then default `composer` to `php`'s composer. When the caller passes in a custom PHP package it will be Composer *from that package* that's used to run `composer install`, and *not* the Composer from `topLevel.php`. However, if no `php` parameter is supplied, then `php` and `composer` will default to `topLevel.php` and `topLevel.php.packages.composer` respectively, which is the desired behaviour. That's in commit [c1aad86](https://github.com/NixOS/nixpkgs/pull/475201/commits/c1aad86e1285ecee6baf6b50534da22534874e15)

Regarding commit [2ca3ef8](https://github.com/NixOS/nixpkgs/pull/475201/commits/2ca3ef87fdef8e2cf1ed51b15c448ab35213394a): when testing this PR with some of our Drupal sites it was necessary to introduce a fix into `composer-install-hook.sh`, which is also in `composer-vendor-hook.sh`, and that restores custom vendor directories specified in `extra.installer-paths` in `composer.json`. See #373626 for the background on that.

@ShamrockLee thank you for the correction about `test -n`, that should be resolved in commit [7477477](https://github.com/NixOS/nixpkgs/pull/475201/commits/74774777df684cc86eb8cde75095bd2ee333edc1).

The failure of *firefly-iii* to build was something of a corner case, since it directly invokes `composerInstallHook` and the default flags (in the hook only) had to be changed to resolve this issue. I changed the *firefly-iii* package to pass `--no-dev` and `--no-scripts` to composer, instead of relying on the defaults, in commit [e0584ce](https://github.com/NixOS/nixpkgs/pull/475201/commits/e0584ce9cb4a2ac0a0699c1fd2294698f69711b8)

Sorry for the long comment. ~~I'm working on re-running `nixpkgs-review` now, but since I'm a novice at contributing, I'd be happy if either of you (@drupol or @ShamrockLee) would like to re-run it instead!~~ Never mind. I got it working!
